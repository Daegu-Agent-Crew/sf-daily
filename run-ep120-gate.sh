#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep120-gate.status .work/ep120-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep120-gate-prompt.txt)" > .work/ep120-gate.log 2>&1
echo "EXIT:$?" >> .work/ep120-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep120-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep120-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP120_GATE_PASS' > .work/ep120-gate.status
else
  echo 'EP120_GATE_FAIL' > .work/ep120-gate.status
fi
