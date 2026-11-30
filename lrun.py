#!/usr/bin/env python3
"""lrun.py: run a PULX computation on the login node, inside Alistair's limits (D73, 30 Nov).

The admins' guidance is under a quarter of a login node. Alistair's rule is at most 3 cores for the
whole account on this node, and at most 2 hours per run. Within that, sessions may run a computation
here without asking. Longer work goes to Slurm, on his yes.

  python3 ~/pulx-board/lrun.py run --item 15 --name gallery --cores 2 --hours 1.5 -- CMD ARGS...
      Waits for room, then runs CMD with nice 10, its thread variables set to --cores, and a hard
      stop at --hours (SIGTERM, then SIGKILL 5 minutes later). Blocks until CMD ends, so start it in
      the background. Output goes to --log, or ~/.pulx_lrun/logs/. Exit code: CMD's own;
      124 if it was stopped at the limit; 2 if refused.
  python3 ~/pulx-board/lrun.py status        what's running, queued and recently finished here
  python3 ~/pulx-board/lrun.py cancel KEY    cancel a queued run, or stop a running one (KEY from status)

Room means: max(cores claimed by lrun runs, cores the account is really using right now, sampled
from /proc over 2 s) + --cores <= 3. Waiting runs start shortest-declared first, and a run's
priority rises the longer it waits, so a long run still gets started. A waiting run that fits starts
even if one ahead of it doesn't (backfill).

It refuses: more than 3 cores or 2 hours; a command that calls sbatch, srun, salloc or deletes files
(the cluster policy keeps those for Alistair's yes). It never deletes anything itself: its state is
one file, rewritten under a lock, plus one log per run.
Environment: PULX_LRUN_CAP (cores, default 3), PULX_LRUN_MAXH (hours, default 2),
PULX_LRUN_DIR (default ~/.pulx_lrun), PULX_LRUN_POLL (seconds between checks, default 20).
"""
import argparse
import fcntl
import json
import os
import re
import signal
import socket
import subprocess
import sys
import time

CAP = float(os.environ.get("PULX_LRUN_CAP", "3"))
MAXH = float(os.environ.get("PULX_LRUN_MAXH", "2"))
DIR = os.path.expanduser(os.environ.get("PULX_LRUN_DIR", "~/.pulx_lrun"))
POLL = float(os.environ.get("PULX_LRUN_POLL", "20"))
HOST = socket.gethostname().split(".")[0]
STATE = os.path.join(DIR, "state.json")
LOCK = os.path.join(DIR, "lock")
FORBIDDEN = re.compile(r"(^|[\s;&|`(])(sbatch|srun|salloc|rm|rmdir|unlink|shred)(\s|$)")
THREAD_VARS = ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "NUMEXPR_NUM_THREADS",
               "VECLIB_MAXIMUM_THREADS", "NUMBA_NUM_THREADS")


def now():
    return time.time()


def stamp(t):
    return time.strftime("%d %b %H:%M", time.localtime(t))


class Locked:
    def __enter__(self):
        os.makedirs(os.path.join(DIR, "logs"), exist_ok=True)
        self.fh = open(LOCK, "a")
        fcntl.flock(self.fh, fcntl.LOCK_EX)
        try:
            with open(STATE) as f:
                self.s = json.load(f)
        except (OSError, ValueError):
            self.s = {"runs": []}
        return self

    def save(self):
        tmp = STATE + ".tmp"
        with open(tmp, "w") as f:
            json.dump(self.s, f, indent=1)
        os.replace(tmp, STATE)          # replaces the state file in place; nothing is deleted

    def __exit__(self, *a):
        fcntl.flock(self.fh, fcntl.LOCK_UN)
        self.fh.close()


def alive(pid):
    try:
        os.kill(pid, 0)
        return True
    except ProcessLookupError:
        return False
    except PermissionError:
        return True


def tidy(s):
    """Mark this host's entries whose process has gone as 'gone' (a crash, or a killed shell)."""
    for r in s["runs"]:
        if r["host"] == HOST and r["status"] in ("queued", "running") and not alive(r["pid"]):
            r["status"], r["end"] = "gone", now()
    s["runs"] = [r for r in s["runs"] if r["status"] in ("queued", "running")] + \
        [r for r in s["runs"] if r["status"] not in ("queued", "running")][-200:]


def account_cores(sample=2.0):
    """Cores this account is using now on this node: CPU-time growth of its processes over `sample` s."""
    uid, tck = os.getuid(), os.sysconf("SC_CLK_TCK")
    def total():
        t = 0
        for p in os.listdir("/proc"):
            if not p.isdigit():
                continue
            try:
                if os.stat("/proc/" + p).st_uid != uid:
                    continue
                with open("/proc/%s/stat" % p) as f:
                    fields = f.read().rsplit(")", 1)[1].split()
                t += int(fields[11]) + int(fields[12])
            except (OSError, ValueError, IndexError):
                pass
        return t
    a = total()
    time.sleep(sample)
    return max(0.0, (total() - a) / tck / sample)


def priority(r, t):
    return r["hours"] - 0.5 * (t - r["enq"]) / 3600.0     # shortest first; waiting raises priority


def cmd_run(a):
    command = a.command[1:] if a.command[:1] == ["--"] else a.command
    if not command:
        sys.exit("lrun: no command given (put it after --)")
    joined = " ".join(command)
    why = []
    if not (0 < a.cores <= CAP):
        why.append("--cores must be between 1 and %g" % CAP)
    if not (0 < a.hours <= MAXH):
        why.append("--hours must be more than 0 and at most %g; longer work goes to Slurm, on Alistair's yes" % MAXH)
    if FORBIDDEN.search(joined):
        why.append("the command calls sbatch/srun/salloc or deletes files; those need Alistair's yes in the terminal")
    if not re.match(r"^[a-z0-9][a-z0-9-]{0,19}$", a.item):
        why.append("--item must be a board ID such as 15 or merge")
    if why:
        print("lrun: refused: " + "; ".join(why), file=sys.stderr)
        return 2
    key = "%s-%d-%d" % (HOST, os.getpid(), int(now()))
    log = a.log or os.path.join(DIR, "logs", "%s_%s_%s.log" % (a.item, re.sub(r"[^A-Za-z0-9_.-]", "_", a.name),
                                                                time.strftime("%Y%m%d-%H%M%S")))
    entry = {"key": key, "host": HOST, "pid": os.getpid(), "item": a.item, "name": a.name, "cores": a.cores,
             "hours": a.hours, "enq": now(), "status": "queued", "cmd": joined[:300], "log": log, "cwd": os.getcwd()}
    with Locked() as L:
        tidy(L.s)
        L.s["runs"].append(entry)
        L.save()
    announced = False
    while True:
        used = account_cores()
        with Locked() as L:
            tidy(L.s)
            me = next((r for r in L.s["runs"] if r["key"] == key), None)
            if me is None or me["status"] == "cancelled":
                print("lrun: cancelled while queued", file=sys.stderr)
                return 2
            here = [r for r in L.s["runs"] if r["host"] == HOST]
            claimed = sum(r["cores"] for r in here if r["status"] == "running")
            free = CAP - max(claimed, used)
            t = now()
            waiting = sorted((r for r in here if r["status"] == "queued"), key=lambda r: (priority(r, t), r["enq"]))
            first_fit = next((r for r in waiting if r["cores"] <= free + 0.25), None)
            if first_fit is not None and first_fit["key"] == key:
                me["status"], me["start"] = "running", t
                L.save()
                break
        if not announced:
            print("lrun: waiting for room (%.1f of %g cores in use); 'lrun.py status' shows the queue" % (CAP - free, CAP),
                  file=sys.stderr)
            announced = True
        time.sleep(POLL)

    env = dict(os.environ)
    n = str(int(a.cores))
    for v in THREAD_VARS:
        env[v] = n
    env["PULX_LRUN_CORES"] = n
    os.makedirs(os.path.dirname(log) or ".", exist_ok=True)
    with open(log, "a") as out:
        out.write("# lrun %s on %s: item %s, %s, %s cores, limit %s h\n# %s\n" % (key, HOST, a.item, a.name, n, a.hours, joined))
        out.flush()
        p = subprocess.Popen(command, stdout=out, stderr=subprocess.STDOUT, env=env,
                             preexec_fn=lambda: (os.setsid(), os.nice(10)))
        def stop(signum=None, frame=None):
            try:
                os.killpg(p.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
        signal.signal(signal.SIGTERM, stop)
        signal.signal(signal.SIGINT, stop)
        timed_out = False
        try:
            rc = p.wait(timeout=a.hours * 3600)
        except subprocess.TimeoutExpired:
            timed_out = True
            stop()
            try:
                p.wait(timeout=300)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)
                p.wait()
            rc = 124
        out.write("# lrun end: rc %s%s\n" % (rc, ", stopped at the %s h limit" % a.hours if timed_out else ""))
    with Locked() as L:
        for r in L.s["runs"]:
            if r["key"] == key:
                r["status"] = "timeout" if timed_out else ("done" if rc == 0 else "failed")
                r["end"], r["rc"] = now(), rc
        L.save()
    if timed_out:
        print("lrun: stopped at the %s h limit; the rest belongs on Slurm (log: %s)" % (a.hours, log), file=sys.stderr)
    return rc


def cmd_status(a):
    used = account_cores(1.0)
    with Locked() as L:
        tidy(L.s)
        L.save()
        here = [r for r in L.s["runs"] if r["host"] == HOST]
    run = [r for r in here if r["status"] == "running"]
    t = now()
    q = sorted((r for r in here if r["status"] == "queued"), key=lambda r: (priority(r, t), r["enq"]))
    print("lrun on %s: cap %g cores, %g h a run. Claimed %g, account using %.1f now." %
          (HOST, CAP, MAXH, sum(r["cores"] for r in run), used))
    for title, rows in (("running", run), ("queued (next first)", q)):
        print(" %s:" % title + ("" if rows else " none"))
        for r in rows:
            since = r.get("start", r["enq"])
            print("   [%s] item %s, %s: %g cores, limit %g h, since %s (%.2f h)" %
                  (r["key"], r["item"], r["name"], r["cores"], r["hours"], stamp(since), (t - since) / 3600))
    done = [r for r in here if r["status"] not in ("running", "queued")][-8:]
    if done:
        print(" recent:")
        for r in done:
            wall = (r.get("end", t) - r.get("start", r["enq"])) / 3600
            print("   item %s, %s: %s (rc %s), %.2f h, %.2f core-h, ended %s" %
                  (r["item"], r["name"], r["status"], r.get("rc", "-"), wall, wall * r["cores"], stamp(r.get("end", t))))
    return 0


def cmd_cancel(a):
    with Locked() as L:
        tidy(L.s)
        r = next((r for r in L.s["runs"] if r["key"] == a.key), None)
        if r is None:
            print("lrun: no run %s" % a.key, file=sys.stderr)
            return 2
        if r["host"] != HOST:
            print("lrun: run %s is on %s; cancel it there" % (a.key, r["host"]), file=sys.stderr)
            return 2
        if r["status"] == "queued":
            r["status"], r["end"] = "cancelled", now()
            L.save()
            print("lrun: cancelled %s" % a.key)
            return 0
        if r["status"] == "running":
            os.kill(r["pid"], signal.SIGTERM)       # lrun stops its command's process group and records it
            print("lrun: asked %s to stop" % a.key)
            return 0
        print("lrun: %s is already %s" % (a.key, r["status"]))
        return 0


def main():
    ap = argparse.ArgumentParser(description="Run PULX work on the login node within Alistair's limits (D73).")
    sub = ap.add_subparsers(dest="what")
    r = sub.add_parser("run")
    r.add_argument("--item", required=True)
    r.add_argument("--name", required=True)
    r.add_argument("--cores", type=float, required=True)
    r.add_argument("--hours", type=float, required=True, help="your honest estimate; also the hard limit")
    r.add_argument("--log")
    r.add_argument("command", nargs=argparse.REMAINDER)
    sub.add_parser("status")
    c = sub.add_parser("cancel")
    c.add_argument("key")
    a = ap.parse_args()
    if a.what == "run":
        if a.cores != int(a.cores):
            sys.exit("lrun: --cores must be a whole number")
        return cmd_run(a)
    if a.what == "status":
        return cmd_status(a)
    if a.what == "cancel":
        return cmd_cancel(a)
    ap.print_help()
    return 2


if __name__ == "__main__":
    sys.exit(main())
