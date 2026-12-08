# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-140-balloon-hoax/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-140-balloon-hoax/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#140 &middot; 2026-12-08</div>'
    '<div class="t">에드거 앨런 포 「기구 사기극」(The Balloon-Hoax, 1844)</div>'
    '<div class="cap">포가 1844년에 발표한 가짜 신문 특보 — 대서양을 사흘에 건넌 기구 빅토리아호의 특대호 외가 뉴욕 선 지면에 실리자 도시 전체가 그 기적을 삼켰다: 시인이 쓴 특보의 디테일(날짜·이름·숫자)은 완벽했고, 헨슨과 케일리의 실패를 지나 메이슨의 아르키메데스 나사 추진기로 여덟 명이 웨일스에서 발진해 양피지 쪽지를 병에 담아 바다에 맡기고, 빠진 강철 연결봉 대신 동풍이 잡아당겨 진로는 아메리카행이 되고, 배들은 신호포로 답했으며 2만5천 피트 상공에서는 별이 보이고 바다가 오목해 보이고 — 75시간 만에 설리번 섬 모래에 내린 여덟 명은 섬 사람들에게 불 없이 데운 커피를 나눴다. 뉴욕은 더 뜨겁게 끓어올랐고 편집국의 밤은 조용했고, 비 온 뒤 물웅덩이에는 특보 한 장이 가라앉았다 — 왜 못 했을지 설명할 사람은 아무도 없었다 (세계 최초의 가짜뉴스 SF)</div>'
    '<img loading="lazy" src="episodes/sf-daily-140-balloon-hoax/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#140 &middot;' not in html, 'index already has #140 card'
markers = ['<div class="ep"><div class="no">#139', '<div class="ep"><div class="no">#138']
marker = None
for m in markers:
    if html.count(m) == 1:
        marker = m
        break
assert marker, 'no insertion marker found'
html2 = html.replace(marker, card + NL + marker, 1)

import re
m = re.search('최신 <b>#([0-9]+)</b>', html2)
assert m, 'stats marker not found'
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#140</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#140 &middot;' in chk and '최신 <b>#140</b>' in chk
print('index.html: #140 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep140-readme-line.txt', encoding='utf-8').read().strip()
assert '#140 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#140 2026-12-08' not in rdm, 'README already has #140'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#140 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #140 history appended')
print('PUBLISH_EDIT_OK')
