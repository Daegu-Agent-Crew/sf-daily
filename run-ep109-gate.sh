#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep109-gate.status .work/ep109-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep109-gate-prompt.txt)" > .work/ep109-gate.log 2>&1
echo "EXIT:$?" >> .work/ep109-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep109-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep109-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP109_GATE_PASS' > .work/ep109-gate.status
else
  echo 'EP109_GATE_FAIL' > .work/ep109-gate.status
fi
