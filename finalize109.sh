#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep109-gate.status)
if [ "$GATE" != "EP109_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo "1/5 gate PASS confirmed"

python3 .work/scroll109.py
echo "2/5 scroll built"

python3 .work/publish109.py
echo "3/5 index/README edited"

cp .work/ep109-prompt.txt ep109-prompt.txt
cp .work/ep109-script.json ep109-script.json
cp .work/run-ep109.sh run-ep109.sh
cp .work/run-ep109-gate.sh run-ep109-gate.sh
cp .work/patch109-prompt.txt patch109-prompt.txt
cp .work/run-ep109-patch.sh run-ep109-patch.sh
cp .work/run-ep109-regate.sh run-ep109-regate.sh

git add episodes/sf-daily-109-a-dream-of-armageddon/page-01.png episodes/sf-daily-109-a-dream-of-armageddon/page-02.png episodes/sf-daily-109-a-dream-of-armageddon/page-03.png episodes/sf-daily-109-a-dream-of-armageddon/scroll.png index.html README.md ep109-prompt.txt ep109-script.json run-ep109.sh run-ep109-gate.sh patch109-prompt.txt run-ep109-patch.sh run-ep109-regate.sh finalize109.sh
git commit -m "SF 데일리 #109 H.G. 웰스 「아르마게돈의 꿈」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo "4/5 pushed"

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-109-a-dream-of-armageddon/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
