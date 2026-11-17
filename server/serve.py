"""Start the game server on the CPUs it may use (owner 2026-11-06).

One process per CPU (procs.py says why processes, not threads). How many:
- WORKERS=<n> in the environment: exactly n
- else the container's CPU limit (Docker `cpus:`), rounded down
- else CPU_SHARE (default 0.8) of the machine's CPUs: always leave some for the system and other programs
So the same image fits a small or a big machine, and a new limit is only a restart away.
"""
import math
import os

import uvicorn


def machine_cpus() -> int:
    try:
        return len(os.sched_getaffinity(0))
    except AttributeError:
        return os.cpu_count() or 1


def limit_cpus() -> float | None:
    """The container's CPU limit (cgroup v2 cpu.max), or None without one."""
    try:
        quota, period = open("/sys/fs/cgroup/cpu.max").read().split()
        return None if quota == "max" else int(quota) / int(period)
    except (OSError, ValueError):
        return None


def workers() -> int:
    if os.environ.get("WORKERS", "auto") != "auto":
        return max(1, int(os.environ["WORKERS"]))
    limit = limit_cpus()
    if limit is not None:
        return max(1, math.floor(limit))
    return max(1, math.floor(machine_cpus() * float(os.environ.get("CPU_SHARE", "0.8"))))


def _worker(host: str, port: int, backlog: int) -> None:
    """One game process with its OWN listening socket on the same port (SO_REUSEPORT): the kernel hands every new
    connection to one of the sockets by a hash, so the connections spread evenly over the processes. With one shared
    socket (uvicorn's workers=n) the processes that were awake most got nearly all of them and kept them for as long as
    the phones stayed connected: in the load test one process held 3,618 connections, another 1,781, most about 60,
    and 20 of 25 processes sat idle (owner 2026-11-17)."""
    import socket
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
    sock.bind((host, port))
    sock.listen(backlog)
    config = uvicorn.Config("main:app", proxy_headers=True,
                            forwarded_allow_ips=os.environ.get("FORWARDED_ALLOW_IPS", "127.0.0.1"),
                            log_level=os.environ.get("LOG_LEVEL", "warning"))
    uvicorn.Server(config).run(sockets=[sock])


def _supervise(n: int, host: str, port: int) -> None:
    """Start n processes, start one again when it dies, stop them all on SIGTERM / SIGINT."""
    import multiprocessing
    import signal
    import time
    ctx = multiprocessing.get_context("spawn")
    procs: list = [None] * n
    stopping = []

    def stop(*_):
        stopping.append(1)

    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    while not stopping:
        for i in range(n):
            if procs[i] is None or not procs[i].is_alive():
                procs[i] = ctx.Process(target=_worker, args=(host, port, 2048), daemon=False)
                procs[i].start()
        time.sleep(1)
    for p in procs:
        if p is not None and p.is_alive():
            p.terminate()
    for p in procs:
        if p is not None:
            p.join(10)


if __name__ == "__main__":
    n = workers()
    print(f"OpenRes server: {n} processes (machine {machine_cpus()} CPUs, limit {limit_cpus()})", flush=True)
    host, port = "0.0.0.0", int(os.environ.get("PORT", "8000"))
    import socket
    if n > 1 and hasattr(socket, "SO_REUSEPORT") and os.environ.get("REUSEPORT", "1") == "1":
        _supervise(n, host, port)
    else:
        uvicorn.run("main:app", host=host, port=port, workers=n,
                    proxy_headers=True, forwarded_allow_ips=os.environ.get("FORWARDED_ALLOW_IPS", "127.0.0.1"),
                    log_level=os.environ.get("LOG_LEVEL", "warning"))
