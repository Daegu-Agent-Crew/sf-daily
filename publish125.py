# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#125 &middot; 2026-12-06</div>'
    '<div class="t">쥘 베른 「베굼의 유산」(Les Cinq cents millions de la Bégum, 1879)</div>'
    '<div class="cap">쥘 베른이 1879년에 발표한 두 도시의 소설 — 인도 베굼의 5억 프랑 유산이 위생학자 사라생과 무기 화학자 슐츠에게 갈라져, 태평양의 건강 도시 프랑스빌과 요새 도시 슈탈슈타트가 나란히 일어난다. 잠입한 알자스인 마르셀이 황소탑에서 본 사거리 10리그의 대포는 프랑스빌까지의 거리와 정확히 같았고 발사일은 9월 13일 밤 11시 45분 — 그러나 초속 1만 미터로 쏘아 올려진 포탄은 영원히 떨어지지 않는 지구의 위성이 되고, 실종한 강철왕은 자기 탄환의 얼음 속에 창 같은 펜을 쥔 채 서명이 끊긴 앉아 있었다 — 도시 폭격과 화학 무기, 총력전을 35년 전에 적은 예언서</div>'
    '<img loading="lazy" src="episodes/sf-daily-125-begums-fortune/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#125 &middot;' not in html, 'index already has #125 card'
marker = '<div class="ep"><div class="no">#124'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#124</b></span>'
new_stats = '<span>최신 <b>#125</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#125 &middot;' in chk and '최신 <b>#125</b>' in chk
print('index.html: #125 card inserted before #124, stats updated')

rdm_line = io.open(base + '/.work/ep125-readme-line.txt', encoding='utf-8').read().strip()
assert '#125 2026-12-06' in rdm_line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#125 2026-12-06' not in rdm, 'README already has #125'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#125' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #125 history appended')
print('PUBLISH_EDIT_OK')
