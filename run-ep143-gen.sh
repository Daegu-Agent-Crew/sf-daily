#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
mkdir -p episodes/sf-daily-143-peter-schlemihl
echo 'EP143_GEN_RUNNING' > .work/ep143-gen.status
for p in 1 2 3; do
  tgt="episodes/sf-daily-143-peter-schlemihl/page-0${p}.png"
  sz0=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz0" -ge 300000 ]; then
    echo "SKIP p${p} already ${sz0}B" >> .work/codex-ep143-gen.log
    continue
  fi
  log=".work/codex-ep143-p${p}.log"
  echo "START p${p} $(date +%H:%M:%S)" >> .work/codex-ep143-gen.log
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep143-p1.txt > "$log" 2>&1
  elif [ "$p" = "2" ]; then
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-143-peter-schlemihl/page-01.png - < .work/prompt-ep143-p2.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-143-peter-schlemihl/page-02.png - < .work/prompt-ep143-p3.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=${sz}" >> .work/codex-ep143-gen.log
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep143-p1.txt >> "$log" 2>&1
    elif [ "$p" = "2" ]; then
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-143-peter-schlemihl/page-01.png - < .work/prompt-ep143-p2.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-143-peter-schlemihl/page-02.png - < .work/prompt-ep143-p3.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  echo "DONE p${p} ${sz}B $(date +%H:%M:%S)" >> .work/codex-ep143-gen.log
done
ok=1
for p in 1 2 3; do
  sz=$(stat -c%s "episodes/sf-daily-143-peter-schlemihl/page-0${p}.png" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/codex-ep143-gen.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP143_GEN_OK' > .work/ep143-gen.status
else
  echo 'EP143_GEN_FAIL' > .work/ep143-gen.status
fi
cat .work/ep143-gen.status
