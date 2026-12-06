#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep129-gate.status)
if [ "$GATE" != "EP129_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish129.py
echo '2/4 scroll built + index/README edited'

cp .work/prompt-ep129-p1.txt prompt-ep129-p1.txt
cp .work/prompt-ep129-p2.txt prompt-ep129-p2.txt
cp .work/prompt-ep129-p3.txt prompt-ep129-p3.txt
cp .work/run-ep129-gen.sh run-ep129-gen.sh
cp .work/ep129-gate-prompt.txt ep129-gate-prompt.txt
cp .work/run-ep129-gate.sh run-ep129-gate.sh
cp .work/publish129.py publish129.py
cp .work/ep129-readme-line.txt ep129-readme-line.txt
cp .work/finalize129.sh finalize129.sh
echo 'copied'

git add episodes/sf-daily-129-thames-valley-catastrophe/page-01.png episodes/sf-daily-129-thames-valley-catastrophe/page-02.png episodes/sf-daily-129-thames-valley-catastrophe/page-03.png episodes/sf-daily-129-thames-valley-catastrophe/scroll.png index.html README.md run-ep129-gen.sh ep129-gate-prompt.txt run-ep129-gate.sh publish129.py ep129-readme-line.txt finalize129.sh
git commit -m "SF 데일리 #129 그랜트 앨런 「템스 강 유역의 대재난」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-129-thames-valley-catastrophe/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
