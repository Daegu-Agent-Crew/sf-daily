# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-142-carnival-of-crime/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-142-carnival-of-crime/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#142 &middot; 2026-12-08</div>'
    '<div class="t">마크 트웨인 「코네티컷의 범죄 카니발」(The Facts Concerning the Recent Carnival of Crime in Connecticut, 1877)</div>'
    '<div class="cap">트웨인이 1868년에 쓰고 1877년 단편집에 수록한 심리 풍자 SF — 완벽하게 행복한 아침 서재에 2피트 난쟉이로 축소된 자기 양심이 곰팡이 핀 몸으로 나타나 \u2018성냥을 하나 다오\u2019라며 인형 의자에 털썩 앉는다. 아홉 살 적엔 7피트였다는 양심은 담배 핑계를 오래 써먹은 탓에 오그라들어 곰팡이까지 피었고, 숙모의 금연 애원이 유일한 마법으로 남아 있다. 숙모의 추궁에 책장에서 굴러떨어진 양심은 끝내 주인에게 찢겨 벽난로에 태워지고 — \u2018양심 없는 자\u2019가 된 주인공은 38건의 옛 원한을 정산하며 불순물 없는 축복을 누린다</div>'
    '<img loading="lazy" src="episodes/sf-daily-142-carnival-of-crime/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#142 &middot;' not in html, 'index already has #142 card'
markers = ['<div class="ep"><div class="no">#141', '<div class="ep"><div class="no">#140']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#142</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#142 &middot;' in chk and '최신 <b>#142</b>' in chk
print('index.html: #142 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep142-readme-line.txt', encoding='utf-8').read().strip()
assert '#142 2026-12-08' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#142 2026-12-08' not in rdm, 'README already has #142'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#142 2026-12-08' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #142 history appended')
print('PUBLISH_EDIT_OK')
