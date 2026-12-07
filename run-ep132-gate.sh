#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep132-gate.status .work/ep132-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep132-gate-prompt.txt)" -i episodes/sf-daily-132-empire-of-the-ants/page-01.png -i episodes/sf-daily-132-empire-of-the-ants/page-02.png -i episodes/sf-daily-132-empire-of-the-ants/page-03.png > .work/ep132-gate.log 2>&1
echo "EXIT:$?" >> .work/ep132-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep132-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep132-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP132_GATE_PASS' > .work/ep132-gate.status
else
  echo 'EP132_GATE_FAIL' > .work/ep132-gate.status
fi