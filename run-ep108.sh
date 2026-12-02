#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep108-p1.png .work/ep108-p2.png .work/ep108-p3.png .work/ep108.status
for p in 1 2 3; do
  log="codex-ep108-p${p}.log"
  codex exec --skip-git-repo-check -s danger-full-access "$(cat "ep108-p${p}.txt")" > "$log" 2>&1
  echo "EXIT:$?" >> "$log"
  if ! python3 .work/validate108.py ".work/ep108-p${p}.png" >> "$log" 2>&1; then
    echo "RETRY p${p}" >> "$log"
    rm -f ".work/ep108-p${p}.png"
    codex exec --skip-git-repo-check -s danger-full-access "$(cat "ep108-p${p}.txt")" >> "$log" 2>&1
    echo "EXIT:$?" >> "$log"
    python3 .work/validate108.py ".work/ep108-p${p}.png" >> "$log" 2>&1
  fi
done
echo '=== FINAL VALIDATION ==='
python3 .work/validate108.py .work/ep108-p1.png .work/ep108-p2.png .work/ep108-p3.png
echo "rc:$?"
echo 'EP108_GEN_DONE' > .work/ep108.status
