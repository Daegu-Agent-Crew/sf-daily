# -*- coding: utf-8 -*-
import io

base = '/data/data/com.termux/files/home/tmp/sf-daily'
NL = chr(10)

card = (
    '<div class="ep"><div class="no">#123 &middot; 2026-12-05</div>'
    '<div class="t">앰브로스 비어스 「카르코사의 주민」(An Inhabitant of Carcosa, 1886)</div>'
    '<div class="cap">앰브로스 비어스가 1886년에 발표한 단편 — 체임버스 「황색의 왕」과 러브크래프트 신화로 이어지는 이름 \'카르코사\'의 원전: 하리의 \'죽음에는 여러 종류가 있다\' 인용구를 곱씹다 정신을 잃고 낯선 황야에서 깨어난 나그네는 마른 풀바다와 기괴한 암석, 이끼에 잠겨 무덤조차 평평해진 비석들 사이를 헤매는데 — 스라소금은 그의 발치를 스치듯 지나가고 활과 횃불을 든 가죽옷의 야인은 알아들을 수 없는 노래만 흥얼한 채 그를 지나가고, 구름 틈에는 낮에도 별이 뜬다: 거목의 뿌리에 갇힌 낡은 비석에 새겨진 이름은 나그네 자신의 이름이고, 해 뜨는 새벽 나무와 태양 사이에 선 그에게는 그림자가 없으며, 늑대들이 도열해 새벽 합창을 부르는 지평선까지의 무덤 언덕은 그가 살던 도시 카르코사의 폐허였다 — 이 이야기를 전해 준 것은, 죽은 자의 영혼이다</div>'
    '<img loading="lazy" src="episodes/sf-daily-123-inhabitant-of-carcosa/scroll.png"></div>'
)

idx_path = base + '/index.html'
html = io.open(idx_path, encoding='utf-8').read()
assert '#123 &middot;' not in html, 'index already has #123 card'
marker = '<div class="ep"><div class="no">#122'
assert html.count(marker) == 1, 'marker count != 1'
html2 = html.replace(marker, card + NL + marker, 1)

old_stats = '<span>최신 <b>#122</b></span>'
new_stats = '<span>최신 <b>#123</b></span>'
assert html2.count(old_stats) == 1, 'stats marker count != 1'
html2 = html2.replace(old_stats, new_stats, 1)
io.open(idx_path, 'w', encoding='utf-8').write(html2)
chk = io.open(idx_path, encoding='utf-8').read()
assert '#123 &middot;' in chk and '최신 <b>#123</b>' in chk
print('index.html: #123 card inserted before #122, stats updated')

rdm_line = io.open(base + '/.work/ep123-readme-line.txt', encoding='utf-8').read().strip()
assert '#123 2026-12-05' in rdm_line, 'readme line missing tag'
assert 'RUN_LOG_PLACEHOLDER' not in rdm_line, 'README line still has RUN_LOG_PLACEHOLDER - fill run history first'
rdm_path = base + '/README.md'
rdm = io.open(rdm_path, encoding='utf-8').read()
assert '#123 2026-12-05' not in rdm, 'README already has #123'
if not rdm.endswith(NL):
    rdm += NL
with io.open(rdm_path, 'a', encoding='utf-8') as f:
    f.write(NL + rdm_line + NL)
assert '#123' in io.open(rdm_path, encoding='utf-8').read()
print('README.md: #123 history appended')
print('PUBLISH_EDIT_OK')