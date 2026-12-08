#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep143-surgery.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep143-surgery-prompt.txt)" -i episodes/sf-daily-143-peter-schlemihl/page-02.png > .work/codex-ep143-surgery.log 2>&1
echo "EXIT:$?" >> .work/codex-ep143-surgery.log
if grep -q 'SURGERY: OK' .work/codex-ep143-surgery.log; then
  echo 'EP143_SURGERY_OK' > .work/ep143-surgery.status
else
  echo 'EP143_SURGERY_FAIL' > .work/ep143-surgery.status
fi
cat .work/ep143-surgery.status
