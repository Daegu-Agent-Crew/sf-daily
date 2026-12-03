#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep111-gate.status .work/ep111-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep111-gate-prompt.txt)" > .work/ep111-gate.log 2>&1
echo "EXIT:$?" >> .work/ep111-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep111-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep111-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP111_GATE_PASS' > .work/ep111-gate.status
else
  echo 'EP111_GATE_FAIL' > .work/ep111-gate.status
fi