---
name: clockout
description: Stop the Upwork job sniper loop in this session. Use when the user says "/clockout", "clock out", "stop the poll", "done for the day".
---
# /clockout

1. CronList, then CronDelete every job whose prompt is `/sniper-tick`.
2. Reply in one line: "Sniper OFF."
