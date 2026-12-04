#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
mkdir -p episodes/sf-daily-120-artist-of-the-beautiful
echo 'EP120_GEN_RUNNING' > .work/ep120-gen.status
for p in 1 2 3; do
  log=".work/codex-ep120-p${p}.log"
  tgt="episodes/sf-daily-120-artist-of-the-beautiful/page-0${p}.png"
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep120-p1.txt > "$log" 2>&1
  elif [ "$p" = "2" ]; then
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-120-artist-of-the-beautiful/page-01.png - < .work/prompt-ep120-p2.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-120-artist-of-the-beautiful/page-02.png - < .work/prompt-ep120-p3.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=$sz" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep120-p1.txt >> "$log" 2>&1
    elif [ "$p" = "2" ]; then
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-120-artist-of-the-beautiful/page-01.png - < .work/prompt-ep120-p2.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-120-artist-of-the-beautiful/page-02.png - < .work/prompt-ep120-p3.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
ok=1
for p in 1 2 3; do
  sz=$(stat -c%s "episodes/sf-daily-120-artist-of-the-beautiful/page-0${p}.png" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/ep120-gen-final.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP120_GEN_DONE' > .work/ep120-gen.status
else
  echo 'EP120_GEN_PARTIAL' > .work/ep120-gen.status
fi
echo 'DRIVER_DONE'
