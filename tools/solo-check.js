// 한 편 보기(#ep=번호) 점검 — GitHub Actions에서 Playwright로 index.html을 연다.
const http = require("http");
const fs = require("fs");
const path = require("path");
const { chromium } = require("playwright");

const root = path.resolve(__dirname, "..");
let failed = 0;
function check(name, ok, detail) {
  console.log((ok ? "✓ " : "✗ ") + name + (ok || !detail ? "" : " — " + detail));
  if (!ok) failed++;
}

const server = http.createServer((req, res) => {
  const url = decodeURIComponent(req.url.split("?")[0]);
  if (url !== "/" && url !== "/index.html") { res.writeHead(404); return res.end(); }
  res.writeHead(200, { "Content-Type": "text/html; charset=utf-8" });
  fs.createReadStream(path.join(root, "index.html")).pipe(res);
});

(async () => {
  await new Promise((r) => server.listen(0, r));
  const base = "http://127.0.0.1:" + server.address().port + "/";
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 400, height: 800 } });
  const errors = [];
  page.on("pageerror", (e) => errors.push(String(e)));
  await page.route(/^https?:\/\/(?!127\.0\.0\.1)/, (route) => route.abort());
  await page.goto(base, { waitUntil: "domcontentloaded" });

  const total = await page.$$eval(".ep", (els) => els.length);
  const visible = () => page.$$eval(".ep", (els) => els.filter((e) => e.offsetParent !== null).length);
  check("목록에 회차 카드가 여러 개", total > 5, String(total));
  check("처음에는 모두 보인다", (await visible()) === total);

  const second = page.locator(".ep").nth(1);
  const no = (await second.locator(".no").textContent()).match(/#\s*(\d+)/)[1];
  await second.locator(".cap").click();
  await page.waitForFunction(() => document.body.classList.contains("sf-solo"));
  check("카드를 누르면 주소가 #ep=번호", (await page.evaluate(() => location.hash)) === "#ep=" + no);
  check("한 편만 보인다", (await visible()) === 1);
  const title = await page.title();
  check("제목이 그 회차로 바뀐다", title.startsWith("SF 데일리 #" + no + " — "), title);
  const mainText = await page.evaluate(() => {
    const el = document.querySelector("[role=main]");
    return el ? el.innerText : "";
  });
  check("그 회차 카드가 본문(role=main)이다", mainText.includes("#" + no) && mainText.length >= 80, mainText.slice(0, 60));
  check("← 전체 목록 줄이 보인다", await page.isVisible(".sfBack"));

  await page.goBack();
  await page.waitForFunction(() => !document.body.classList.contains("sf-solo"));
  check("뒤로 가면 목록으로 돌아온다", (await visible()) === total);

  await page.goto(base + "#ep=" + no, { waitUntil: "domcontentloaded" });
  check("주소로 바로 열어도 한 편만 보인다", (await visible()) === 1);
  await page.click(".sfBack a");
  await page.waitForFunction(() => !document.body.classList.contains("sf-solo"));
  check("← 전체 목록을 누르면 목록", (await visible()) === total);

  await page.goto(base + "#ep=999999", { waitUntil: "domcontentloaded" });
  check("없는 번호면 목록 그대로", (await visible()) === total);

  check("페이지 오류 없음", errors.length === 0, errors.join(" | "));
  await browser.close();
  server.close();
  if (failed) { console.log(failed + "개 실패"); process.exit(1); }
  console.log("모두 통과");
})().catch((e) => { console.error(e); process.exit(1); });
