#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
[ -f "$HOME/.openclaw/workspace/.env" ] && source "$HOME/.openclaw/workspace/.env"
export OPENAI_API_KEY
rm -f .work/ep124-gate.status .work/ep124-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep124-gate-prompt.txt)" -i episodes/sf-daily-124-news-from-nowhere/page-01.png -i episodes/sf-daily-124-news-from-nowhere/page-02.png -i episodes/sf-daily-124-news-from-nowhere/page-03.png > .work/ep124-gate.log 2>&1
echo "EXIT:$?" >> .work/ep124-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep124-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep124-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP124_GATE_PASS' > .work/ep124-gate.status
else
  echo 'EP124_GATE_FAIL' > .work/ep124-gate.status
fi