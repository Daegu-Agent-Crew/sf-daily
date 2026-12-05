#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep123-gate.status)
if [ "$GATE" != "EP123_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/5 gate PASS confirmed'

python3 .work/scroll123.py
echo '2/5 scroll built'

python3 .work/publish123.py
echo '3/5 index/README edited'

cp .work/prompt-ep123-p1.txt prompt-ep123-p1.txt
cp .work/prompt-ep123-p2.txt prompt-ep123-p2.txt
cp .work/prompt-ep123-p3.txt prompt-ep123-p3.txt
cp .work/ep123-script.json ep123-script.json
cp .work/run-ep123-gen.sh run-ep123-gen.sh
cp .work/ep123-gate-prompt.txt ep123-gate-prompt.txt
cp .work/run-ep123-gate.sh run-ep123-gate.sh
cp .work/scroll123.py scroll123.py
cp .work/publish123.py publish123.py
cp .work/finalize123.sh finalize123.sh

git add episodes/sf-daily-123-inhabitant-of-carcosa/page-01.png episodes/sf-daily-123-inhabitant-of-carcosa/page-02.png episodes/sf-daily-123-inhabitant-of-carcosa/page-03.png episodes/sf-daily-123-inhabitant-of-carcosa/scroll.png index.html README.md ep123-script.json run-ep123-gen.sh ep123-gate-prompt.txt run-ep123-gate.sh scroll123.py publish123.py finalize123.sh
git commit -m "SF 데일리 #123 앰브로스 비어스 「카르코사의 주민」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS)"
git push origin main
echo '4/5 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-123-inhabitant-of-carcosa/scroll.png")
echo "5/5 raw=$CODE"
echo "FINALIZE_OK $CODE $LOCAL"