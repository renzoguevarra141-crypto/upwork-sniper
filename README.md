# Upwork Job Sniper for Claude Code

Texts your phone when a good Upwork job gets posted. Runs inside Claude Code: type `/clockin` when you sit
down, `/clockout` when you leave. Every 10 minutes it pulls the newest jobs, scores them against your
keywords, and sends you the good ones on iMessage, Telegram, Discord or ntfy.

No API keys for Claude. It uses the Upwork connector inside Claude Code, on your normal Claude plan.

## What you need

1. **Claude Code** (desktop app or CLI).
2. **The Upwork connector** turned on: claude.ai > Settings > Connectors > Upwork > Connect, sign in as your
   freelancer account. In Claude Code, run `/mcp` and check Upwork shows as connected.
3. **Python 3** (already on every Mac).

## Setup (5 minutes)

```bash
git clone <this repo> upwork-sniper && cd upwork-sniper
cp config.example.json config.json
cp .env.example .env
```

1. Open `config.json`: put YOUR niche in `searches` (the Upwork search queries) and `good_words`
   (words that make a job a fit). `bad_words` kills a job on sight.
2. Open `.env`: pick ONE `NOTIFY_CHANNEL` and fill its lines.
   - **iMessage** (Mac only): `IMESSAGE_TO=` your number or Apple ID. First send pops a macOS "allow
     Terminal to control Messages" box, say OK.
   - **Telegram**: message @BotFather, `/newbot`, copy the token. Send your bot any message, then open
     `https://api.telegram.org/bot<TOKEN>/getUpdates` and copy the `chat` `id`.
   - **Discord**: a channel's Settings > Integrations > Webhooks > New Webhook > Copy Webhook URL.
   - **ntfy** (easiest, free): install the ntfy app, subscribe to a long random topic like
     `mike-upwork-8f3k2`, put the same name in `NTFY_TOPIC`.
3. Test it: `python3 sniper/sniper.py test`. Your phone should buzz.

## Use it

Open Claude Code in this folder, then:

- `/clockin` starts it (one run now, then every 10 min while the session is open)
- `/sniper-tick` runs it once by hand
- `/clockout` stops it

It only reads Upwork. It never applies, boosts, spends Connects or messages anyone.

## Tuning

| Setting | What it does |
|---|---|
| `max_age_minutes` | ignore jobs older than this |
| `max_proposals` | skip jobs that already have more proposals than this |
| `min_fixed_budget` | skip tiny fixed price jobs |
| `skip_countries` | e.g. `["India", "Pakistan"]` |
| `go_score` | higher = fewer, better texts. Each good word is 2 points, fresh posts and few proposals add more |
| `max_alerts_per_day` | daily cap on texts |

Want it to do more (draft the proposal, build a demo) when a GO lands? Add that as a step 2 in
`.claude/skills/sniper-tick/SKILL.md`. Claude follows whatever you write there.
