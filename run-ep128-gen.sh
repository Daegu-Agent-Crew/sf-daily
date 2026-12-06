#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
mkdir -p episodes/sf-daily-128-eiros-and-charmion
echo 'EP128_GEN_RUNNING' > .work/ep128-gen.status
for p in 1 2 3; do
  tgt="episodes/sf-daily-128-eiros-and-charmion/page-0${p}.png"
  sz0=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz0" -ge 300000 ]; then
    echo "SKIP p${p} already ${sz0}B" >> .work/ep128-gen-final.log
    continue
  fi
  log=".work/codex-ep128-p${p}.log"
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep128-p1.txt > "$log" 2>&1
  elif [ "$p" = "2" ]; then
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-128-eiros-and-charmion/page-01.png - < .work/prompt-ep128-p2.txt > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-128-eiros-and-charmion/page-02.png - < .work/prompt-ep128-p3.txt > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$tgt" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p} sz=${sz}" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < .work/prompt-ep128-p1.txt >> "$log" 2>&1
    elif [ "$p" = "2" ]; then
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-128-eiros-and-charmion/page-01.png - < .work/prompt-ep128-p2.txt >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-128-eiros-and-charmion/page-02.png - < .work/prompt-ep128-p3.txt >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
ok=1
for p in 1 2 3; do
  sz=$(stat -c%s "episodes/sf-daily-128-eiros-and-charmion/page-0${p}.png" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/ep128-gen-final.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP128_GEN_OK' > .work/ep128-gen.status
else
  echo 'EP128_GEN_FAIL' > .work/ep128-gen.status
fi
cat .work/ep128-gen-final.log | tail -5

