#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep138-gate.status .work/ep138-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep138-gate-prompt.txt)" -i episodes/sf-daily-138-great-keinplatz/page-01.png -i episodes/sf-daily-138-great-keinplatz/page-02.png -i episodes/sf-daily-138-great-keinplatz/page-03.png > .work/ep138-gate.log 2>&1
echo "EXIT:$?" >> .work/ep138-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep138-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep138-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP138_GATE_PASS' > .work/ep138-gate.status
else
  echo 'EP138_GATE_FAIL' > .work/ep138-gate.status
fi
cat .work/ep138-gate.status