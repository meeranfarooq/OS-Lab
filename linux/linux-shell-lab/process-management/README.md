# Managing Processes

## ps: show running processes

| Command         | Description                                     |
|-----------------|-------------------------------------------------|
| `ps`            | Processes associated with the current terminal  |
| `ps -ef`        | All processes, full-format listing              |
| `ps aux`        | Detailed information about running processes    |
| `ps -u $USER`   | Processes owned by the current user             |
| `ps -p PID`     | Information about a specific process            |

## top: real-time view

Keys while `top` is running:

- `P` sort by CPU usage
- `M` sort by memory usage
- `k` request termination of a process by PID
- `q` quit

## kill: send a signal to a process

```bash
sleep 300 &                      # run in background for 300 seconds
jobs -l                          # find PID
ps -ef | grep '[s]leep 300'      # or find it this way
kill PID                         # terminate
ps -p PID                        # verify it ended
kill -9 PID                      # force termination if needed
```

## nice / renice: scheduling priority

Nice values range from -20 (highest priority) to 19 (lowest). Default is 0.

```bash
nice -n 10 sleep 300 &
ps -o pid,ni,cmd -C sleep
renice 15 -p PID
```

## fg / bg: job control

```bash
sleep 300      # 1. start a foreground process
# Ctrl + Z     # 2. suspend it
jobs           # 3. list jobs
bg             # 4. resume in background
fg             # 5. bring back to foreground
# Ctrl + C     # 6. terminate
```

With several jobs, use job numbers: `bg %1`, `fg %1`.
