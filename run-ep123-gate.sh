#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep123-gate.status .work/ep123-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep123-gate-prompt.txt)" -i episodes/sf-daily-123-inhabitant-of-carcosa/page-01.png -i episodes/sf-daily-123-inhabitant-of-carcosa/page-02.png -i episodes/sf-daily-123-inhabitant-of-carcosa/page-03.png > .work/ep123-gate.log 2>&1
echo "EXIT:$?" >> .work/ep123-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep123-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep123-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP123_GATE_PASS' > .work/ep123-gate.status
else
  echo 'EP123_GATE_FAIL' > .work/ep123-gate.status
fi
