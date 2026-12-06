#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep128-gate.status .work/ep128-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep128-gate-prompt.txt)" -i episodes/sf-daily-128-eiros-and-charmion/page-01.png -i episodes/sf-daily-128-eiros-and-charmion/page-02.png -i episodes/sf-daily-128-eiros-and-charmion/page-03.png > .work/ep128-gate.log 2>&1
echo "EXIT:$?" >> .work/ep128-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep128-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep128-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP128_GATE_PASS' > .work/ep128-gate.status
else
  echo 'EP128_GATE_FAIL' > .work/ep128-gate.status
fi
