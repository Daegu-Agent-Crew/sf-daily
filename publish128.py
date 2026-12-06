# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-128-eiros-and-charmion/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-128-eiros-and-charmion/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#128 &middot; 2026-12-06</div>'
    '<div class="t">에드거 앨런 포 「에이로스와 샤미온의 대화」(The Conversation of Eiros and Charmion, 1839)</div>'
    '<div class="cap">에드거 앨런 포가 1839년에 발표한, 혜성 충돌로 지구가 멸망하는 SF의 원전 — 세계가 이미 끝난 뒤 죽은 자들의 하늘 아이든에서 두 영혼이 마주 앉는다: 왜 나를 에이로스라 부르지? 이제부터 그게 너의 이름이야. 회상 속 1839년의 지구 — 흐린 붉은 혜성이 발표되고, 공기보다 희박하다는 과학의 안심이 사람들을 낙원으로 데려간다(폭발적으로 무성해진 잎사귀). 그러나 첫 통증과 함께 밝혀지는 대기의 비밀: 공기는 산소와 질소, 스물하나 대 일흔아홉 — 질소가 전부 사라진다면? 가장 희박하던 희망이 가장 희박한 절망이 되고, 혜성의 핵이 머리 위에 내려앉을 때 낯선 흰 빛이 만물을 꿰뚫는다(최대 무음 스플래시 — 세계의 연소는 칸 사이에서). 다시 구름의 평원 — 모든 것이 한꺼번에 타올랐다, 그 불의 이름은 천사들에게도 없다. 두 영혼이 나란히 앉은 밤, 구름 위에는 물소리가 없다.</div>'
    '<img loading="lazy" src="episodes/sf-daily-128-eiros-and-charmion/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#128 &middot;' not in html, 'index already has #128 card'
markers = ['<div class="ep"><div class="no">#127', '<div class="ep"><div class="no">#126']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#128</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#128 &middot;' in chk and '최신 <b>#128</b>' in chk
print('index.html: #128 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep128-readme-line.txt', encoding='utf-8').read().strip()
assert '#128 2026-12-06' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#128 2026-12-06' not in rdm, 'README already has #128'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#128 2026-12-06' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #128 history appended')
print('PUBLISH_EDIT_OK')

