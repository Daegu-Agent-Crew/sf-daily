#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep131-gate.status .work/ep131-gate.verdict
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep131-gate-prompt.txt)" -i episodes/sf-daily-131-the-tachypomp/page-01.png -i episodes/sf-daily-131-the-tachypomp/page-02.png -i episodes/sf-daily-131-the-tachypomp/page-03.png > .work/ep131-gate.log 2>&1
echo "EXIT:$?" >> .work/ep131-gate.log
LASTVERDICT=$(grep 'VERDICT:' .work/ep131-gate.log | tail -1)
echo "$LASTVERDICT" > .work/ep131-gate.verdict
if [ "$LASTVERDICT" = "VERDICT: PASS" ]; then
  echo 'EP131_GATE_PASS' > .work/ep131-gate.status
else
  echo 'EP131_GATE_FAIL' > .work/ep131-gate.status
fi
