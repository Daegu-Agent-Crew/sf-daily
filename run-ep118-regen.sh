#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
cp episodes/sf-daily-118-metamorphosis/page-02.png .work/ep118-orig-p2.png
echo 'EP118_REGEN_RUNNING' > .work/ep118-regen.status
for p in 1 2; do
  log=".work/codex-ep118-p${p}-regen.log"
  tgt="episodes/sf-daily-118-metamorphosis/page-0${p}.png"
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep118-p1-regen.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-118-metamorphosis/page-01.png - < .work/prompt-ep118-p2-regen.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=$sz" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep118-p1-regen.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-118-metamorphosis/page-01.png - < .work/prompt-ep118-p2-regen.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
sz1=$(stat -c%s episodes/sf-daily-118-metamorphosis/page-01.png 2>/dev/null || echo 0)
sz2=$(stat -c%s episodes/sf-daily-118-metamorphosis/page-02.png 2>/dev/null || echo 0)
echo "page-01 ${sz1}B page-02 ${sz2}B" > .work/ep118-regen-final.log
if [ "$sz1" -ge 300000 ] && [ "$sz2" -ge 300000 ]; then
  echo 'EP118_REGEN_DONE' > .work/ep118-regen.status
else
  echo 'EP118_REGEN_PARTIAL' > .work/ep118-regen.status
fi
echo 'DRIVER_DONE'
