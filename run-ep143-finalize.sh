#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep143-gate.status)
if [ "$GATE" != "EP143_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish143.py
echo '2/4 scroll built + index/README edited'

cp .work/ep143-gate-prompt.txt ep143-gate-prompt.txt
cp .work/ep143-gate.log ep143-gate.log
cp .work/run-ep143-gate.sh run-ep143-gate.sh
cp .work/ep143-readme-line.txt ep143-readme-line.txt
cp .work/run-ep143-gen.sh run-ep143-gen.sh
cp .work/publish143.py publish143.py
cp .work/run-ep143-finalize.sh run-ep143-finalize.sh
cp .work/codex-ep143-surgery.log codex-ep143-surgery.log
cp .work/codex-ep143-surgery2.log codex-ep143-surgery2.log
cp .work/run-ep143-surgery.sh run-ep143-surgery.sh
cp .work/run-ep143-surgery2.sh run-ep143-surgery2.sh
cp .work/ep143-surgery-prompt.txt ep143-surgery-prompt.txt
cp .work/ep143-surgery2-prompt.txt ep143-surgery2-prompt.txt
echo 'copied'

git add episodes/sf-daily-143-peter-schlemihl/page-01.png episodes/sf-daily-143-peter-schlemihl/page-02.png episodes/sf-daily-143-peter-schlemihl/page-03.png episodes/sf-daily-143-peter-schlemihl/scroll.png index.html README.md ep143-gate-prompt.txt ep143-gate.log run-ep143-gate.sh ep143-readme-line.txt run-ep143-gen.sh publish143.py run-ep143-finalize.sh codex-ep143-surgery.log codex-ep143-surgery2.log run-ep143-surgery.sh run-ep143-surgery2.sh ep143-surgery-prompt.txt ep143-surgery2-prompt.txt
git commit -m "SF 데일리 #143 아델베르트 폰 샤미소 「그림자를 판 사나이」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 — 00:30 실행분 선정·생성, 02:30 실행분 게이트 FAIL → 꼬리 PIL 수술 2차 후 03:00 실행분 게이트 PASS·발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-143-peter-schlemihl/scroll.png")
echo "raw=$CODE"
HEADCODE=$(echo "$CODE" | cut -d' ' -f1)
if [ "$HEADCODE" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"