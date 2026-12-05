#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
mkdir -p episodes/sf-daily-124-news-from-nowhere
echo 'EP124_GEN_RUNNING' > .work/ep124-gen.status
for p in 1 2 3; do
  tgt="episodes/sf-daily-124-news-from-nowhere/page-0${p}.png"
  sz0=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz0" -ge 300000 ]; then
    echo "SKIP p${p} already ${sz0}B" >> .work/ep124-gen-final.log
    continue
  fi
  log=".work/codex-ep124-p${p}.log"
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep124-p1.txt > "$log" 2>&1
  elif [ "$p" = "2" ]; then
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-124-news-from-nowhere/page-01.png - < .work/prompt-ep124-p2.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-124-news-from-nowhere/page-02.png - < .work/prompt-ep124-p3.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=${sz}" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep124-p1.txt >> "$log" 2>&1
    elif [ "$p" = "2" ]; then
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-124-news-from-nowhere/page-01.png - < .work/prompt-ep124-p2.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-124-news-from-nowhere/page-02.png - < .work/prompt-ep124-p3.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
ok=1
for p in 1 2 3; do
  sz=$(stat -c%s "episodes/sf-daily-124-news-from-nowhere/page-0${p}.png" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/ep124-gen-final.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP124_GEN_DONE' > .work/ep124-gen.status
else
  echo 'EP124_GEN_PARTIAL' > .work/ep124-gen.status
fi
echo 'DRIVER_DONE'