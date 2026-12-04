#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
mkdir -p episodes/sf-daily-119-sea-serpent
echo 'EP119_GEN_RUNNING' > .work/ep119-gen.status
for p in 1 2 3; do
  out="episodes/sf-daily-119-sea-serpent/page-0${p}.png"
  log=".work/codex-ep119-p${p}.log"
  sz=$(stat -c%s "$out" 2>/dev/null || echo 0)
  if [ "$sz" -ge 300000 ]; then
    echo "SKIP p${p} (exists ${sz}B)" >> "$log"
    continue
  fi
  prev=$((p-1))
  if [ "$p" = "1" ]; then
    codex exec --skip-git-repo-check -s danger-full-access - < ".work/prompt-ep119-p${p}.txt" > "$log" 2>&1
  else
    codex exec --skip-git-repo-check -s danger-full-access -i "episodes/sf-daily-119-sea-serpent/page-0${prev}.png" - < ".work/prompt-ep119-p${p}.txt" > "$log" 2>&1
  fi
  echo "EXIT:$?" >> "$log"
  sz=$(stat -c%s "$out" 2>/dev/null || echo 0)
  if [ "$sz" -lt 300000 ]; then
    echo "RETRY p${p}" >> "$log"
    if [ "$p" = "1" ]; then
      codex exec --skip-git-repo-check -s danger-full-access - < ".work/prompt-ep119-p${p}.txt" >> "$log" 2>&1
    else
      codex exec --skip-git-repo-check -s danger-full-access -i "episodes/sf-daily-119-sea-serpent/page-0${prev}.png" - < ".work/prompt-ep119-p${p}.txt" >> "$log" 2>&1
    fi
    echo "EXIT:$?" >> "$log"
  fi
done
ok=1
for p in 1 2 3; do
  out="episodes/sf-daily-119-sea-serpent/page-0${p}.png"
  sz=$(stat -c%s "$out" 2>/dev/null || echo 0)
  echo "page-0${p}.png ${sz}B" >> .work/ep119-gen-final.log
  [ "$sz" -lt 300000 ] && ok=0
done
if [ "$ok" = "1" ]; then
  echo 'EP119_GEN_DONE' > .work/ep119-gen.status
else
  echo 'EP119_GEN_PARTIAL' > .work/ep119-gen.status
fi
echo 'DRIVER_DONE'