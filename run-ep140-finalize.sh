#!/data/data/com.termux/files/usr/bin/bash
set -e
cd /data/data/com.termux/files/home/tmp/sf-daily

GATE=$(cat .work/ep140-gate.status)
if [ "$GATE" != "EP140_GATE_PASS" ]; then
  echo "GATE_NOT_PASS: $GATE"
  exit 1
fi
echo '1/4 gate PASS confirmed'

python3 publish140.py
echo '2/4 scroll built + index/README edited'

cp .work/ep140-gate-prompt.txt ep140-gate-prompt.txt
cp .work/ep140-gate.log ep140-gate.log
cp .work/run-ep140-gate.sh run-ep140-gate.sh
cp .work/ep140-readme-line.txt ep140-readme-line.txt
echo 'copied'

git add episodes/sf-daily-140-balloon-hoax/page-01.png episodes/sf-daily-140-balloon-hoax/page-02.png episodes/sf-daily-140-balloon-hoax/page-03.png episodes/sf-daily-140-balloon-hoax/scroll.png index.html README.md ep140-gate-prompt.txt ep140-gate.log run-ep140-gate.sh ep140-readme-line.txt run-ep140-finalize.sh run-ep140-gen.sh publish140.py
git commit -m "SF 데일리 #140 에드거 앨런 포 「기구 사기극」 3페이지 발행 (말풍선 B안, 시각 감정 게이트 PASS — 16:30 실행분 선정·생성, 이후 실행분 게이트·발행)"
git push origin main
echo '3/4 pushed'

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git ls-remote origin main | cut -f1)
echo "local=$LOCAL remote=$REMOTE"
if [ "$LOCAL" != "$REMOTE" ]; then echo "PUSH_NOT_LANDED"; exit 1; fi

CODE=$(curl -s -o /dev/null -w "%{http_code} %{size_download}" "https://raw.githubusercontent.com/Daegu-Agent-Crew/sf-daily/main/episodes/sf-daily-140-balloon-hoax/scroll.png")
echo "raw=$CODE"
if [ "${CODE%% *}" != "200" ]; then echo "RAW_NOT_200"; exit 1; fi
echo "FINALIZE_OK $CODE $LOCAL"
