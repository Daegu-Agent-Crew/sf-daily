#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep142-surgery.status .work/ep142-surg-p2.status .work/ep142-surg-p3.status
codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-142-carnival-of-crime/page-02.png - < .work/ep142-surgery-p2-prompt.txt > .work/codex-ep142-surgery-p2.log 2>&1 &
P2=$!
codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-142-carnival-of-crime/page-03.png - < .work/ep142-surgery-p3-prompt.txt > .work/codex-ep142-surgery-p3.log 2>&1 &
P3=$!
wait $P2; E2=$?; echo "EXIT:$E2" >> .work/codex-ep142-surgery-p2.log
wait $P3; E3=$?; echo "EXIT:$E3" >> .work/codex-ep142-surgery-p3.log
if grep -q 'SURGERY: OK' .work/codex-ep142-surgery-p2.log; then echo 'P2_OK' > .work/ep142-surg-p2.status; else echo 'P2_FAIL' > .work/ep142-surg-p2.status; fi
if grep -q 'SURGERY: OK' .work/codex-ep142-surgery-p3.log; then echo 'P3_OK' > .work/ep142-surg-p3.status; else echo 'P3_FAIL' > .work/ep142-surg-p3.status; fi
S2=$(cat .work/ep142-surg-p2.status); S3=$(cat .work/ep142-surg-p3.status)
if [ "$S2" = "P2_OK" ] && [ "$S3" = "P3_OK" ]; then echo 'EP142_SURGERY_OK' > .work/ep142-surgery.status; else echo "EP142_SURGERY_FAIL $S2 $S3" > .work/ep142-surgery.status; fi
cat .work/ep142-surgery.status
