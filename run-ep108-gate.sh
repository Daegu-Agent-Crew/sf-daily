#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep108-gate.status .work/ep108-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep108-gate-prompt.txt)" > .work/ep108-gate.log 2>&1
echo "EXIT:$?" >> .work/ep108-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep108-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep108-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP108_GATE_PASS' > .work/ep108-gate.status
else
  echo 'EP108_GATE_FAIL' > .work/ep108-gate.status
fi
