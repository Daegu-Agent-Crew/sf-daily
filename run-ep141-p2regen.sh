#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/tmp/sf-daily
mv episodes/sf-daily-141-heideggers-experiment/page-02.png .work/141-p2-orig.png
echo 'P2REGEN_RUNNING' > .work/ep141-p2regen.status
codex exec --skip-git-repo-check -s danger-full-access -i episodes/sf-daily-141-heideggers-experiment/page-01.png - < .work/prompt-ep141-p2-v2.txt > .work/codex-ep141-p2v2.log 2>&1 || true
sz=$(stat -c%s episodes/sf-daily-141-heideggers-experiment/page-02.png 2>/dev/null || echo 0)
if [ "$sz" -lt 300000 ]; then
  echo "P2REGEN_FAIL sz=${sz}" > .work/ep141-p2regen.status
  cp .work/141-p2-orig.png episodes/sf-daily-141-heideggers-experiment/page-02.png
  exit 1
fi
h1=$(md5sum episodes/sf-daily-141-heideggers-experiment/page-02.png | cut -d' ' -f1)
h2=$(md5sum .work/141-p2-orig.png | cut -d' ' -f1)
h3=$(md5sum episodes/sf-daily-141-heideggers-experiment/page-03.png | cut -d' ' -f1)
if [ "$h1" = "$h2" ] || [ "$h1" = "$h3" ]; then
  echo "P2REGEN_STALE hash-dup" > .work/ep141-p2regen.status
  cp .work/141-p2-orig.png episodes/sf-daily-141-heideggers-experiment/page-02.png
  exit 1
fi
echo "P2REGEN_OK sz=${sz}" > .work/ep141-p2regen.status
echo "P2REGEN_OK sz=${sz}"
