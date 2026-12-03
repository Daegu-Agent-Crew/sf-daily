#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep113-gate.status .work/ep113-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep113-gate-prompt.txt)" > .work/ep113-gate.log 2>&1
echo "EXIT:$?" >> .work/ep113-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep113-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep113-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP113_GATE_PASS' > .work/ep113-gate.status
else
  echo 'EP113_GATE_FAIL' > .work/ep113-gate.status
fi
