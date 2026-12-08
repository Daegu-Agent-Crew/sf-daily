#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
rm -f .work/ep143-surgery2.status
codex exec --skip-git-repo-check -s danger-full-access "$(cat .work/ep143-surgery2-prompt.txt)" -i episodes/sf-daily-143-peter-schlemihl/page-01.png -i episodes/sf-daily-143-peter-schlemihl/page-02.png > .work/codex-ep143-surgery2.log 2>&1
echo "EXIT:$?" >> .work/codex-ep143-surgery2.log
if grep -q 'SURGERY: OK' .work/codex-ep143-surgery2.log; then
  echo 'EP143_SURGERY2_OK' > .work/ep143-surgery2.status
else
  echo 'EP143_SURGERY2_FAIL' > .work/ep143-surgery2.status
fi
cat .work/ep143-surgery2.status