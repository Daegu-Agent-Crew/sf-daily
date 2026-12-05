#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep121-gate.status .work/ep121-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep121-gate-prompt.txt)" > .work/ep121-gate.log 2>&1
echo "EXIT:$?" >> .work/ep121-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep121-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep121-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP121_GATE_PASS' > .work/ep121-gate.status
else
  echo 'EP121_GATE_FAIL' > .work/ep121-gate.status
fi
