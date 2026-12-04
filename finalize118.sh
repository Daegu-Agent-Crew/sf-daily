#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep118-gate.status)
if [ "$GATE" != "EP118_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo "1/5 gate PASS confirmed"

python3 .work/scroll118.py
echo "2/5 scroll built"

python3 .work/publish118.py
echo "3/5 index/README edited"

cp .work/ep118-gate-prompt.txt ep118-gate-prompt.txt
cp .work/run-ep118-gate.sh run-ep118-gate.sh
cp .work/ep118-patch-prompt.txt ep118-patch-prompt.txt
cp .work/run-ep118-patch.sh run-ep118-patch.sh
cp .work/scroll118.py scroll118.py
cp .work/publish118.py publish118.py
cp .work/finalize118.sh finalize118.sh

cp .work/prompt-ep118-p1-regen.txt prompt-ep118-p1-regen.txt
cp .work/prompt-ep118-p2-regen.txt prompt-ep118-p2-regen.txt
cp .work/run-ep118-regen.sh run-ep118-regen.sh

git add episodes/sf-daily-118-metamorphosis/page-01.png episodes/sf-daily-118-metamorphosis/page-02.png episodes/sf-daily-118-metamorphosis/page-03.png episodes/sf-daily-118-metamorphosis/scroll.png index.html README.md ep118-gate-prompt.txt run-ep118-gate.sh ep118-patch-prompt.txt run-ep118-patch.sh prompt-ep118-p1-regen.txt prompt-ep118-p2-regen.txt run-ep118-regen.sh scroll118.py publish118.py finalize118.sh
git commit -m "SF 데일리 #118 프란츠 카프카 「변신」 3페이지 발행 (말풍선 B안, 1·2페이지 교정 재생성 후 재게이트 PASS)"
git push origin main
echo "4/5 pushed"

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-118-metamorphosis/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
