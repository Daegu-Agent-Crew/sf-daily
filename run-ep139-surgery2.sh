#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep139-surgery2.status
codex exec --skip-git-repo-check -s danger-full-access -i .work/139-p2-orig.png - < .work/ep139-surgery2-prompt.txt > .work/ep139-surgery2.log 2>&1
echo "EXIT:$?" >> .work/ep139-surgery2.log
if grep -q 'SURGERY: OK' .work/ep139-surgery2.log; then
  echo 'EP139_SURGERY2_OK' > .work/ep139-surgery2.status
else
  echo 'EP139_SURGERY2_FAIL' > .work/ep139-surgery2.status
fi
cat .work/ep139-surgery2.status
