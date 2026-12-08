#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep139-gate.status .work/ep139-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep139-gate-prompt.txt)" -i episodes/sf-daily-139-scheherazade/page-01.png -i episodes/sf-daily-139-scheherazade/page-02.png -i episodes/sf-daily-139-scheherazade/page-03.png > .work/ep139-gate.log 2>&1
echo "EXIT:$?" >> .work/ep139-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep139-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep139-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP139_GATE_PASS' > .work/ep139-gate.status
else
  echo 'EP139_GATE_FAIL' > .work/ep139-gate.status
fi
cat .work/ep139-gate.status
