#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep122-gate.status .work/ep122-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep122-gate-prompt.txt)" > .work/ep122-gate.log 2>&1
echo "EXIT:$?" >> .work/ep122-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep122-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep122-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP122_GATE_PASS' > .work/ep122-gate.status
else
  echo 'EP122_GATE_FAIL' > .work/ep122-gate.status
fi
