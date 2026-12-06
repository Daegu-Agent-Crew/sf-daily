# -*- coding: utf-8 -*-
import io
from PIL import Image

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

# 1) scroll
srcs = [base + '/episodes/sf-daily-129-thames-valley-catastrophe/page-0%d.png' % i for i in (1, 2, 3)]
pages = [Image.open(s).convert('RGB') for s in srcs]
canvas = Image.new('RGB', (pages[0].width, sum(p.height for p in pages)), 'white')
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
canvas.save(base + '/episodes/sf-daily-129-thames-valley-catastrophe/scroll.png', optimize=True)
print('scroll built:', canvas.size)

# 2) index.html card
card = (
    '<div class="ep"><div class="no">#129 &middot; 2026-12-07</div>'
    '<div class="t">그랜트 앨런 「템스 강 유역의 대재난」(The Thames Valley Catastrophe, 1897)</div>'
    '<div class="cap">그랜트 앨런이 1897년에 발표한, 열극 분출로 템스 강 유역이 통째로 불바다가 되는 재난 SF의 고전 — 미국 지질학자가 말한 "대지는 몬태나에서 마흔 마일이나 갈라진다네"에 "그런 일은 잉글랜드에선 일어나지 않아요"라 웃던 아침, 다리 위에서 마지막 풍경을 딱 일 분 더 바라본 남자의 하루가 시작된다. 코랄색 벽이 골짜기를 채우고, 워드는 "그래 — 내가 말한, 바로 그거야!"를 남기고 사라지고, 자전거 페달 위의 아버지는 불바다를 등지고 언덕길을 오른다. 경고는 아무도 믿지 않는다 — "정신병원이나 돌아가시오!", "급할수록 돌아간다니까!". 세계가 끝나가는데 회중시계로 4분 30초를 재며 펑크 타이어를 꿰매고, 끓는 강의 흰 증기 구름을 지나, 노을 언덕에서 회중시계를 꺼내 드는 순간 깨달는다 — 오늘은, 아버지의 생일. 램프빛 응접실의 재회, 마차 안 가족, 창밖 등불처럼 타오르는 햄프스테드 — 쿡햄 다리에서 여기까지 한 시간 반, 런던은 더 이상 없었다.</div>'
    '<img loading="lazy" src="episodes/sf-daily-129-thames-valley-catastrophe/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#129 &middot;' not in html, 'index already has #129 card'
markers = ['<div class="ep"><div class="no">#128', '<div class="ep"><div class="no">#127']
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
html2 = html2.replace('최신 <b>#%s</b>' % m.group(1), '최신 <b>#129</b>', 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#129 &middot;' in chk and '최신 <b>#129</b>' in chk
print('index.html: #129 card inserted, stats updated')

# 3) README
line = io.open(base + '/.work/ep129-readme-line.txt', encoding='utf-8').read().strip()
assert '#129 2026-12-07' in line, 'readme line missing tag'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#129 2026-12-07' not in rdm, 'README already has #129'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + line + NL)
assert '#129 2026-12-07' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #129 history appended')
print('PUBLISH_EDIT_OK')

