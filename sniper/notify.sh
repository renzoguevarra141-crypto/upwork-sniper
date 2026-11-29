#!/bin/bash
# Sends one text to your phone. Usage: sniper/notify.sh "message"
# Channel comes from .env (NOTIFY_CHANNEL). Prints SENT or FAILED.
DIR="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$DIR/.env" ] && set -a && . "$DIR/.env" && set +a
MSG="$1"
[ "${SNIPER_DRY:-0}" = 1 ] && { echo "DRY (not sent): $MSG"; exit 0; }
case "${NOTIFY_CHANNEL:-}" in
  imessage)
    osascript - "$MSG" "$IMESSAGE_TO" <<'AS' >/dev/null 2>&1
on run argv
  with timeout of 45 seconds
    tell application "Messages"
      set svc to 1st account whose service type = iMessage
      send (item 1 of argv) to participant (item 2 of argv) of svc
    end tell
  end timeout
end run
AS
    ;;
  telegram)
    curl -sf -X POST "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
      --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" --data-urlencode "text=${MSG}" >/dev/null ;;
  discord)
    python3 -c 'import json,sys;print(json.dumps({"content":sys.argv[1][:1900]}))' "$MSG" |
      curl -sf -H "Content-Type: application/json" -d @- "$DISCORD_WEBHOOK_URL" >/dev/null ;;
  ntfy)
    curl -sf -d "$MSG" "https://ntfy.sh/${NTFY_TOPIC}" >/dev/null ;;
  *) echo "FAILED: set NOTIFY_CHANNEL in .env"; exit 2 ;;
esac
rc=$?
[ $rc -eq 0 ] && echo SENT || echo "FAILED rc=$rc"
exit $rc
