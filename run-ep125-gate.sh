#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep125-gate.status .work/ep125-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep125-gate-prompt.txt)" -i episodes/sf-daily-125-begums-fortune/page-01.png -i episodes/sf-daily-125-begums-fortune/page-02.png -i episodes/sf-daily-125-begums-fortune/page-03.png > .work/ep125-gate.log 2>&1
echo "EXIT:$?" >> .work/ep125-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep125-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep125-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP125_GATE_PASS' > .work/ep125-gate.status
else
  echo 'EP125_GATE_FAIL' > .work/ep125-gate.status
fi
