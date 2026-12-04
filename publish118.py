# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#118 &middot; 2026-12-04</div>'
    '<div class="t">프란츠 카프카 「변신」(Die Verwandlung, 1915)</div>'
    '<div class="cap">세계 문학사에서 가장 유명한 첫 문장 — 불긋한 꿈에서 깨어나 보니 나는, 한 마리 벌레였다: 여행 외판원 그레고르 잠자는 하루아침에 벌레가 되고 5시 기차와 권리 대리인의 추궁, 이빨로 돌린 열쇠와 열린 문을 지나 신문지와 사과로 방 깊숙이 밀려난다 — 모피 여인의 액자만이 그의 마지막 영토, 그레테의 음식과 바이올린 소리는 차츰 멀어지고 「저건, 오빠가 아니에요」라는 말이 문을 닫는다 · 새벽의 고요(무음 칸)와 파출부의 「드디어, 죽었어요!」, 그리고 이른 봄 전차 속에서 활짝 피어 있는 딸 — 18칸</div>'
    '<img loading="lazy" src="episodes/sf-daily-118-metamorphosis/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#118 &middot;' not in html, 'index already has #118 card'
marker = '<div class="ep"><div class="no">#117'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#117</b></span>'
new_stats = '<span>최신 <b>#118</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#118 &middot;' in chk and '최신 <b>#118</b>' in chk
print('index.html: #118 card inserted before #117, stats updated')

rdm_line = "- #118 2026-12-04: 프란츠 카프카 「변신」(Die Verwandlung, 1915) — 1912년 집필·1915년 출간, 세계 문학사에서 가장 유명한 첫 문장을 가진 중편을 18칸으로 · 불긋한 꿈에서 깨어나 보니 나는, 한 마리 벌레였다(1칸 첫 훅 — 18칸 봄 전차와 환형), 4시 반의 자명종과 5시 기차, 문 너머 권리 대리인의 추궁, 이빨로 돌린 열쇠로 열린 문(5칸) — 아무도 그의 말을 알아듣지 못했다(3칸 · 대리인의 도주는 6칸 무음 거터), 신문지로 몰아붙이는 파란 제복의 아버지(7칸 — 아버지는 그보다 훨씬 커 보였다), 그레테의 음식 시험과 썩어 가는 채소(8칸), 비워져 가는 방과 모피 여인 액자를 몸으로 감싼 그레고르(9칸 · 체호프의 소도구 액자-사과-바이올린 체인), 과일 그릇에서 날아와 등딱지에 박힌 사과(10칸 스플래시 — 어머니의 애원 「그레고르를 살려 줘요!」), 아무도 빼 주지 않은 채 시들어 간 사과와 천장 거꾸로 산책(11~12칸 무음 부감), 하숙 신사 셋과 그레테의 바이올린 — 나는 짐승인가 음악이 이렇게 나를 움직이다니(13칸), 계약 파기의 소동(14칸), 「저건, 오빠가 아니에요」(15칸 — 가족에게 짐이 되지 않는 것이 그의 마지막 걱정이었다), 새벽의 무음 칸(16칸 — 죽음은 칸 밖), 파출부의 「보세요, 식구분들 — 드디어, 죽었어요!」(17칸 · 원작의 씩씩한 무신경), 이른 봄 전차 안에서 활짝 몸을 펴는 딸과 그것을 새로 보는 부모(18칸 결말 — 소설의 마지막 문장) · 16:30 실행분 #116·#117 발행 중단분 백로그 완결 후 원작 선정·대본 설계·3페이지 생성(말풍선 B안) 후 발행 중단, 18:30 실행분 시각 감정 게이트 1차 FAIL(1페이지 4칸 대리인 풍선 좌측 경계 잘림) — PIL 수술 3회 실패로 원복, 20:30 실행분 재게이트 2차 FAIL(자명종 다이얼 추가 숫자·풍선 경계 잔존·2페이지 10칸 스플래시 크기 미달) → 1·2페이지 교정 재생성(자명종 무숫자 다이얼·풍선 경계 여백·10칸 스플래시 확대) 후 재게이트 PASS·발행 완료"
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#118 2026-12-04' not in rdm, 'README already has #118'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#118' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #118 history appended')
print('PUBLISH_EDIT_OK')