#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep124-gate.status)
if [ "$GATE" != "EP124_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll124.py
echo '2/5 scroll built'

python3 .work/publish124.py
echo '3/5 index/README edited'

cp .work/prompt-ep124-p1.txt prompt-ep124-p1.txt
cp .work/prompt-ep124-p2.txt prompt-ep124-p2.txt
cp .work/prompt-ep124-p3.txt prompt-ep124-p3.txt
cp .work/ep124-script.json ep124-script.json
cp .work/run-ep124-gen.sh run-ep124-gen.sh
cp .work/ep124-gate-prompt.txt ep124-gate-prompt.txt
cp .work/run-ep124-gate.sh run-ep124-gate.sh
cp .work/scroll124.py scroll124.py
cp .work/publish124.py publish124.py
cp .work/finalize124.sh finalize124.sh

git add episodes/sf-daily-124-news-from-nowhere/page-01.png episodes/sf-daily-124-news-from-nowhere/page-02.png episodes/sf-daily-124-news-from-nowhere/page-03.png episodes/sf-daily-124-news-from-nowhere/scroll.png index.html README.md ep124-script.json run-ep124-gen.sh ep124-gate-prompt.txt run-ep124-gate.sh scroll124.py publish124.py finalize124.sh
git commit -m "SF 데일리 #124 윌리엄 모리스 「어디에도 없는 곳에서 온 소식」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-124-news-from-nowhere/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"