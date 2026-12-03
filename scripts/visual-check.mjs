// Opens the built site in a real browser, screenshots key pages on desktop and mobile,
// and fails the run on JavaScript errors or sideways scrolling.
import { chromium } from "playwright";
import { mkdirSync } from "node:fs";

const base = process.env.SITE_URL || "http://127.0.0.1:4173";
const pages = ["/", "/about", "/work", "/work/her-digital-playbook", "/expertise", "/approach", "/interview", "/contact"];
const sizes = { desktop: { width: 1366, height: 820 }, mobile: { width: 390, height: 844 } };
mkdirSync("screenshots", { recursive: true });

const browser = await chromium.launch();
const problems = [];
for (const [label, viewport] of Object.entries(sizes)) {
  const ctx = await browser.newContext({ viewport });
  for (const path of pages) {
    const page = await ctx.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    page.on("console", (m) => m.type() === "error" && errors.push(m.text()));
    await page.goto(base + path, { waitUntil: "networkidle" });
    await page.waitForTimeout(2500); // let the entrance animations finish
    const name = (path === "/" ? "home" : path.slice(1).replace(/\//g, "-")) + "-" + label;
    await page.screenshot({ path: `screenshots/${name}.png` });
    // full-page capture of the pages with the most design work
    if (["/", "/about"].includes(path)) {
      await page.evaluate(async () => { for (let y = 0; y < document.body.scrollHeight; y += 500) { scrollTo(0, y); await new Promise(r => setTimeout(r, 120)); } scrollTo(0, 0); });
      await page.waitForTimeout(800);
      await page.screenshot({ path: `screenshots/${name}-full.png`, fullPage: true });
    }
    if (await page.evaluate(() => document.documentElement.scrollWidth > innerWidth + 1)) errors.push("page scrolls sideways");
    if (errors.length) problems.push(`${label} ${path}: ${[...new Set(errors)].join(" | ")}`);
    await page.close();
  }
  await ctx.close();
}
await browser.close();
if (problems.length) { console.error("Problems found:\n" + problems.join("\n")); process.exit(1); }
console.log("Visual check passed. Screenshots saved to ./screenshots");
