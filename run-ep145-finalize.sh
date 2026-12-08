#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep145-gate.status)
if [ "$GATE" != "EP145_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 .work/publish145.py
echo '2/4 scroll built + index/README edited'

cp .work/ep145-gate-prompt.txt ep145-gate-prompt.txt
cp .work/ep145-gate.log ep145-gate.log
cp .work/run-ep145-gate.sh run-ep145-gate.sh
cp .work/ep145-readme-line.txt ep145-readme-line.txt
cp .work/run-ep145-gen.sh run-ep145-gen.sh
cp .work/publish145.py publish145.py
cp .work/run-ep145-finalize.sh run-ep145-finalize.sh
echo 'copied'

git add episodes/sf-daily-145-the-lost-room/page-01.png episodes/sf-daily-145-the-lost-room/page-02.png episodes/sf-daily-145-the-lost-room/page-03.png episodes/sf-daily-145-the-lost-room/scroll.png index.html README.md ep145-gate-prompt.txt ep145-gate.log run-ep145-gate.sh ep145-readme-line.txt run-ep145-gen.sh run-ep145-finalize.sh publish145.py
git commit -m "SF 데일리 #145 피츠-제임스 오브라이언 「잃어버린 방」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 1차 PASS — 06:30 실행분 #144 발행 확인 후 #145 선정·대본 설계·생성·게이트 1차 PASS 후 중단, 08:30 실행분 발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-145-the-lost-room/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo 'FINALIZE_OK $CODE $LOCAL'
