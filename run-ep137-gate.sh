#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep137-gate.status .work/ep137-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep137-gate-prompt.txt)" -i episodes/sf-daily-137-the-truth-about-pyecraft/page-01.png -i episodes/sf-daily-137-the-truth-about-pyecraft/page-02.png -i episodes/sf-daily-137-the-truth-about-pyecraft/page-03.png > .work/ep137-gate.log 2>&1
echo "EXIT:$?" >> .work/ep137-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep137-gate.log | tail -1 | sed 's/^[*]*VERDICT: PASS.*$/VERDICT: PASS/;s/^\*\*VERDICT: PASS.*$/VERDICT: PASS/' | head -c 200)
echo "$LASTVERDICT" > .work/ep137-gate.verdict
if echo "$LASTVERDICT" | grep -q '^VERDICT: PASS'; then
  echo 'EP137_GATE_PASS' > .work/ep137-gate.status
else
  echo 'EP137_GATE_FAIL' > .work/ep137-gate.status
fi
cat .work/ep137-gate.status