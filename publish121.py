# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#121 &middot; 2026-12-05</div>'
    '<div class="t">에드거 앨런 포 「스핑크스」(The Sphinx, 1846)</div>'
    '<div class="cap">에드거 앨런 포가 1846년에 발표한 착시 공포 단편 — 콜레라가 도시를 휩쓸던 여름 허드슨 강변 오두막으로 피신한 화자는 민둥산 사면을 내려오는 전열함보다 큰 두개골 문양의 괴물을 목격하고 실신하고, 며칠 뒤 같은 창가에서 그것을 다시 본 순간에도 옆의 철학자 친구 눈에는 아무것도 보이지 않는다: 광기의 징조라 여긴 화자에게 친구는 모든 오류는 거리의 착각에서 온다는 강의와 함께 자리를 바꿔 앉아 낡은 박물지를 펼치는데 — 창살 거미줄을 타고 오르던 것은 가슴에 해골 문양을 지닌 스핑크스 나방, 길이도 눈동자까지의 거리도 십육분의 일 인치 — 진짜 괴물은 강 건너 도시에 남아 있었다</div>'
    '<img loading="lazy" src="episodes/sf-daily-121-the-sphinx/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#121 &middot;' not in html, 'index already has #121 card'
marker = '<div class="ep"><div class="no">#120'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#120</b></span>'
new_stats = '<span>최신 <b>#121</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#121 &middot;' in chk and '최신 <b>#121</b>' in chk
print('index.html: #121 card inserted before #120, stats updated')

rdm_line = io.open(base + '/.work/ep121-readme-line.txt', encoding='utf-8').read().strip()
assert '#121 2026-12-05' in rdm_line, 'readme line missing tag'
assert 'RUN_LOG_PLACEHOLDER' not in rdm_line, 'README line still has RUN_LOG_PLACEHOLDER - fill run history first'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#121 2026-12-05' not in rdm, 'README already has #121'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#121' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #121 history appended')
print('PUBLISH_EDIT_OK')
