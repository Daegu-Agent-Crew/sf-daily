#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
mkdir -p episodes/sf-daily-132-empire-of-the-ants
echo 'EP132_GEN_RUNNING' > .work/ep132-gen.status
for p in 1 2 3; do
  tgt="episodes/sf-daily-132-empire-of-the-ants/page-0${p}.png"
  sz0=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz0" -ge 300000 ]; then
    echo "SKIP p${p} already ${sz0}B" >> .work/ep132-gen-final.log
    continue
  fi
  log=".work/codex-ep132-p${p}.log"
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep132-p1.txt > "$log" 2>&1
  elif [ "$p" = "2" ]; then
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-132-empire-of-the-ants/page-01.png - < .work/prompt-ep132-p2.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-132-empire-of-the-ants/page-02.png - < .work/prompt-ep132-p3.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=${sz}" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep132-p1.txt >> "$log" 2>&1
    elif [ "$p" = "2" ]; then
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-132-empire-of-the-ants/page-01.png - < .work/prompt-ep132-p2.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-132-empire-of-the-ants/page-02.png - < .work/prompt-ep132-p3.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
ok=1
for p in 1 2 3; do
  sz=$(stat -c%s "episodes/sf-daily-132-empire-of-the-ants/page-0${p}.png" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/ep132-gen-final.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP132_GEN_OK' > .work/ep132-gen.status
else
  echo 'EP132_GEN_FAIL' > .work/ep132-gen.status
fi
tail -5 .work/ep132-gen-final.log