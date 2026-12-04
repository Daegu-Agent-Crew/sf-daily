#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep120-gate.status)
if [ "$GATE" != "EP120_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll120.py
echo '2/5 scroll built'

python3 .work/publish120.py
echo '3/5 index/README edited'

cp .work/prompt-ep120-p1.txt prompt-ep120-p1.txt
cp .work/prompt-ep120-p2.txt prompt-ep120-p2.txt
cp .work/prompt-ep120-p3.txt prompt-ep120-p3.txt
cp .work/ep120-script.json ep120-script.json
cp .work/run-ep120-gen.sh run-ep120-gen.sh
cp .work/ep120-gate-prompt.txt ep120-gate-prompt.txt
cp .work/run-ep120-gate.sh run-ep120-gate.sh
cp .work/scroll120.py scroll120.py
cp .work/publish120.py publish120.py
cp .work/finalize120.sh finalize120.sh

git add episodes/sf-daily-120-artist-of-the-beautiful/page-01.png episodes/sf-daily-120-artist-of-the-beautiful/page-02.png episodes/sf-daily-120-artist-of-the-beautiful/page-03.png episodes/sf-daily-120-artist-of-the-beautiful/scroll.png index.html README.md ep120-script.json run-ep120-gen.sh ep120-gate-prompt.txt run-ep120-gate.sh scroll120.py publish120.py finalize120.sh
git commit -m "SF 데일리 #120 너새니얼 호손 「아름다움을 만드는 장인」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-120-artist-of-the-beautiful/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
