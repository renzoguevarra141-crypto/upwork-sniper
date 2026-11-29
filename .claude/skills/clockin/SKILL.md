---
name: clockin
description: Start the Upwork job sniper in THIS Claude Code session. Runs /sniper-tick now and then every 10 minutes while the session is open. Use when the user says "/clockin", "clock in", "start the poll", "I'm at my desk".
---
# /clockin

1. CronList. If a job with the prompt `/sniper-tick` already exists, do not add a second one.
2. Invoke the `loop` skill with args `10m /sniper-tick` (one tick now, then every 10 minutes).
3. Reply in one line: "Sniper ON, first tick running. /clockout to stop."

The loop only lives while this Claude Code session is open. Closing the session stops it too.
