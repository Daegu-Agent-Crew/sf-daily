# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#119 &middot; 2026-12-04</div>'
    '<div class="t">한스 크리스티안 안데르센 「대해뱀」(Den store Søslange, 1859)</div>'
    '<div class="cap">1859년 안데르센이 대서양 해저 전신 케이블을 바다 생물의 눈으로 그린 최초의 기술-SF 동화 — 천진한 청어 떼 위로 하늘에서 끝없이 긴 것이 가라앉는다: 스스로 뿌리쳤다는 뱀(물개), 닻대도 씹는 한 입거리(상어), 피부 없는 괴물(군체), 죽은 인간의 물건(해우) — 바다의 학자들이 저마다 「이해할 수 없는 것」을 부르는 동안 그 속을 인간의 생각이 빛처럼 달리고, 혼자 내려간 가장 작은 물고기만이 심해 낙원과 잠든 모자와 아이를 지나 정답에 가장 가까이 갔다 — 동쪽에서 서쪽으로, 제 꼬리를 무는 미드가르드 뱀처럼 · 18칸</div>'
    '<img loading="lazy" src="episodes/sf-daily-119-sea-serpent/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#119 &middot;' not in html, 'index already has #119 card'
marker = '<div class="ep"><div class="no">#118'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#118</b></span>'
new_stats = '<span>최신 <b>#119</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#119 &middot;' in chk and '최신 <b>#119</b>' in chk
print('index.html: #119 card inserted before #118, stats updated')

rdm_line = "- #119 2026-12-04: 한스 크리스티안 안데르센 「대해뱀」(Den store Søslange, 1859) — 1859년 발표, 1857~58년 대서양 해저 전신 케이블 부설을 바다 생물의 눈으로 본 최초의 기술-SF 동화 · 아버지도 어머니도 모른 채 바다는 온통 우리의 것이라던 청어 떼 위로 하늘에서 끝없이 긴 것이 가라앉기 시작하고(1칸 첫 훅 — 18칸 환형), 유럽과 아메리카를 잇는 대서양 전신 케이블(3칸), 해저 모래 위 케이블(4칸 무음), 가만히 두자 우리한테 오지도 않는데(5칸 — 난 저게 뭔지 알고 싶어), 돌고래는 나의 재주에 바쁘다(6칸 — 아무것도 보지 못했다), 뱀은 스스로 뿌리쳤다는 물개(7칸 — 대해뱀을 믿는 자가 되었다), 가장 작은 물고기만이 혼자 내려가 심해 낙원(8칸~9칸 무음)과 침몰선에 잠든 모자와 아이 — 그들이 다시 깨지 못한다는 걸 물고기는 몰랐다(10칸 정적), 고래 앞 콩알만 한 꼬마 물고기의 삼켜 주지 마세요 저는 맛도 없어요(11칸 크기 대비 스플래시), 닻대도 씹는 상어와 톱치의 합류(12칸 — 소문은 바다 전체로 퍼졌다), 비늘도 피부도 없다는 군체·위장이 없다는 뱀장어·물고기냐 식물이냐 위에서 만든 물건이냐(13~14칸 감별 — 대답은 없었다), 그러나 그 속을 인간의 생각이 빛처럼 달리고 있었다(15칸 인지 반전 — 얼마든지 물어라, 끌어 올려지면 나는 다시 나로 돌아간다), 알 수 없는 것들끼리의 대소동(16칸 스플래시 — 실례!), 위에서 떨어진 것은 죽거나 죽는다 인간의 미끼니 손대지 말라는 해우의 연설과 물고들의 쓸모없다!(17칸 밤 발광 — …저것은 바다에서 가장 경이로운 존재다), 동쪽에서 서쪽으로 제 꼬리를 무는 미드가르드 뱀처럼 — 생각은 소리 없이 달린다, 우리의 대해뱀!(18칸 피날레 · 2칸 낙하 훅의 환형 회수) · 18:30 실행분 원작 선정·대본 설계·3페이지 생성(말풍선 B안) 후 발행 중단, 20:30 실행분 시각 감정 게이트 1차 FAIL(풍선 3~4줄 조판·11·16·18칸 스플래시 크기·18칸 대양 규모 구도) — 3페이지 교정 재생성(풍선 2줄 이하·스플래시 확대·18칸 대양 구도), 22:30 실행분 재게이트 2차 FAIL(18칸 케이블이 닫힌 고리로 읽히지 않음 — 제 꼬리를 무는 환형 결말) — 18칸 원형 고리 교정 재생성(22:30 실행분 개시·00:30 실행분 완료), 00:30 실행분 재게이트에서 16칸 최대 칸 크기·17칸 풍선 글자 크기 FAIL — PIL 수술(16칸 확대·17칸 재식자) 후 02:30 실행분 재게이트 PASS·발행 완료"
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#119 2026-12-04' not in rdm, 'README already has #119'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#119' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #119 history appended')
print('PUBLISH_EDIT_OK')
