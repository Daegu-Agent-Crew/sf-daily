#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep119-gate.status)
if [ "$GATE" != "EP119_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo "1/5 gate PASS confirmed"

python3 .work/scroll119.py
echo "2/5 scroll built"

python3 .work/publish119.py
echo "3/5 index/README edited"

cp .work/prompt-ep119-p1.txt prompt-ep119-p1.txt
cp .work/prompt-ep119-p2.txt prompt-ep119-p2.txt
cp .work/prompt-ep119-p3.txt prompt-ep119-p3.txt
cp .work/ep119-script.json ep119-script.json
cp .work/run-ep119-gen.sh run-ep119-gen.sh
cp .work/ep119-gate-prompt.txt ep119-gate-prompt.txt
cp .work/run-ep119-gate.sh run-ep119-gate.sh
cp .work/prompt-ep119-p1-regen.txt prompt-ep119-p1-regen.txt
cp .work/prompt-ep119-p2-regen.txt prompt-ep119-p2-regen.txt
cp .work/prompt-ep119-p3-regen.txt prompt-ep119-p3-regen.txt
cp .work/run-ep119-regen.sh run-ep119-regen.sh
cp .work/src119-wikisource.txt src119-wikisource.txt
cp .work/scroll119.py scroll119.py
cp .work/publish119.py publish119.py
cp .work/finalize119.sh finalize119.sh

git add episodes/sf-daily-119-sea-serpent/page-01.png episodes/sf-daily-119-sea-serpent/page-02.png episodes/sf-daily-119-sea-serpent/page-03.png episodes/sf-daily-119-sea-serpent/scroll.png index.html README.md ep119-script.json run-ep119-gen.sh ep119-gate-prompt.txt run-ep119-gate.sh src119-wikisource.txt scroll119.py publish119.py finalize119.sh
git commit -m "SF 데일리 #119 한스 크리스티안 안데르센 「대해뱀」 3페이지 발행 (말풍선 B안, 18칸 제 꼬리무는 고리 교정 후 재게이트 PASS)"
git push origin main
echo "4/5 pushed"

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-119-sea-serpent/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
