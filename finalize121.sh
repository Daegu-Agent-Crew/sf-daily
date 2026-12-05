#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep121-gate.status)
if [ "$GATE" != "EP121_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll121.py
echo '2/5 scroll built'

python3 .work/publish121.py
echo '3/5 index/README edited'

cp .work/prompt-ep121-p1.txt prompt-ep121-p1.txt
cp .work/prompt-ep121-p2.txt prompt-ep121-p2.txt
cp .work/prompt-ep121-p3.txt prompt-ep121-p3.txt
cp .work/ep121-script.json ep121-script.json
cp .work/run-ep121-gen.sh run-ep121-gen.sh
cp .work/ep121-gate-prompt.txt ep121-gate-prompt.txt
cp .work/run-ep121-gate.sh run-ep121-gate.sh
cp .work/scroll121.py scroll121.py
cp .work/publish121.py publish121.py
cp .work/finalize121.sh finalize121.sh

git add episodes/sf-daily-121-the-sphinx/page-01.png episodes/sf-daily-121-the-sphinx/page-02.png episodes/sf-daily-121-the-sphinx/page-03.png episodes/sf-daily-121-the-sphinx/scroll.png index.html README.md ep121-script.json run-ep121-gen.sh ep121-gate-prompt.txt run-ep121-gate.sh scroll121.py publish121.py finalize121.sh
git commit -m "SF 데일리 #121 에드거 앨런 포 「스핑크스」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-121-the-sphinx/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"
