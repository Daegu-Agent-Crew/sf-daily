#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep139-surgery.status
codex exec --skip-git-repo-check -s danger-full-access -i .work/139-p1-orig.png - < .work/ep139-surgery-prompt.txt > .work/ep139-surgery.log 2>&1
echo "EXIT:$?" >> .work/ep139-surgery.log
if grep -q 'SURGERY: OK' .work/ep139-surgery.log; then
  echo 'EP139_SURGERY_OK' > .work/ep139-surgery.status
else
  echo 'EP139_SURGERY_FAIL' > .work/ep139-surgery.status
fi
cat .work/ep139-surgery.status
