#!/usr/bin/env bash
# GitHub push hodisasi haqida Telegram'ga xabar yuboradi.
# Kerakli muhit o'zgaruvchilari: TELEGRAM_BOT_TOKEN, TELEGRAM_CHAT_ID, GITHUB_EVENT_PATH
set -euo pipefail

if [[ -z "${TELEGRAM_BOT_TOKEN:-}" || -z "${TELEGRAM_CHAT_ID:-}" ]]; then
  echo "TELEGRAM_BOT_TOKEN yoki TELEGRAM_CHAT_ID sozlanmagan, xabar yuborilmadi."
  exit 0
fi

EVENT="${GITHUB_EVENT_PATH:?GITHUB_EVENT_PATH topilmadi}"
MAX_COMMITS=10

# HTML parse_mode uchun maxsus belgilarni ekranlash
esc() { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }

repo=$(jq -r '.repository.full_name' "$EVENT" | esc)
repo_url=$(jq -r '.repository.html_url' "$EVENT")
branch=$(jq -r '.ref | sub("^refs/(heads|tags)/"; "")' "$EVENT" | esc)
pusher=$(jq -r '.pusher.name // .sender.login' "$EVENT" | esc)
compare=$(jq -r '.compare // empty' "$EVENT")
created=$(jq -r '.created' "$EVENT")
deleted=$(jq -r '.deleted' "$EVENT")
forced=$(jq -r '.forced' "$EVENT")
total=$(jq '.commits | length' "$EVENT")

if [[ "$deleted" == "true" ]]; then
  text="🗑 <b>${repo}</b>: <code>${branch}</code> branch o'chirildi (${pusher})"
else
  header="🚀 <b><a href=\"${repo_url}\">${repo}</a></b>"
  [[ "$created" == "true" ]] && header+=" · yangi branch"
  [[ "$forced" == "true" ]] && header+=" · ⚠️ force push"

  # Har bir commit: qisqa hash (havola), xabarning birinchi qatori, muallif
  commits=$(jq -r --argjson max "$MAX_COMMITS" '
    .commits[-$max:][] |
    [ .id[0:7], .url, (.message | split("\n")[0]), .author.name ] | @tsv
  ' "$EVENT" | while IFS=$'\t' read -r sha url msg author; do
    printf '• <a href="%s">%s</a> %s — <i>%s</i>\n' \
      "$url" "$sha" "$(printf '%s' "$msg" | esc)" "$(printf '%s' "$author" | esc)"
  done)

  # Fayl o'zgarishlari (barcha commitlar bo'yicha, takrorlanmasdan)
  read -r added modified removed < <(jq -r '
    [ ([.commits[].added[]]    | unique | length),
      ([.commits[].modified[]] | unique | length),
      ([.commits[].removed[]]  | unique | length) ] | @tsv
  ' "$EVENT")

  text="${header}
🌿 Branch: <code>${branch}</code>
👤 Push qildi: ${pusher}
📦 Commitlar: ${total} ta
📁 Fayllar: +${added} qo'shildi, ~${modified} o'zgardi, -${removed} o'chirildi

${commits}"
  if (( total > MAX_COMMITS )); then
    text+="
…va yana $(( total - MAX_COMMITS )) ta commit"
  fi
  [[ -n "$compare" ]] && text+="

🔗 <a href=\"${compare}\">O'zgarishlarni ko'rish</a>"
fi

# Telegram xabar chegarasi 4096 belgi
text="${text:0:4000}"

curl -sS --fail-with-body -X POST \
  "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" \
  --data-urlencode "text=${text}" \
  --data-urlencode "parse_mode=HTML" \
  --data-urlencode "disable_web_page_preview=true" \
  > /dev/null

echo "Telegram'ga xabar yuborildi."
