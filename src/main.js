// Princess Immanuel — portfolio interactions.
// Everything here is progressive enhancement: the page works without it.

const root = document.documentElement;
const $ = (s, el = document) => el.querySelector(s);
const $$ = (s, el = document) => [...el.querySelectorAll(s)];

// Motion preference is read here (not in CSS) so the stylesheet needs no media queries.
const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
if (reduce) root.classList.add("rm");

// ---------- footer year ----------
const year = $("#year");
if (year) year.textContent = new Date().getFullYear();

// ---------- full-screen menu ----------
const menuBtn = $(".menu-btn");
const menu = $("#menu");
const menuLabel = $(".menu-label");

function setMenu(open) {
  root.classList.toggle("menu-open", open);
  menuBtn.setAttribute("aria-expanded", String(open));
  menuLabel.textContent = open ? "Close" : "Menu";
  if (open) {
    setTimeout(() => $("a", menu)?.focus({ preventScroll: true }), 50);
  } else if (menu.contains(document.activeElement)) {
    menuBtn.focus({ preventScroll: true });
  }
}
menuBtn.addEventListener("click", () => setMenu(!root.classList.contains("menu-open")));
window.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && root.classList.contains("menu-open")) setMenu(false);
});

// ---------- in-page navigation ----------
// Native hash jumps get lost on phones while the page is scroll-locked behind the menu,
// so every in-page link scrolls with our own animation, aimed at the live position of its target.
let scrollRun = 0;
const ease = (t) => (t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2);

function scrollToTarget(el) {
  const run = ++scrollRun;
  const offset = parseFloat(getComputedStyle(root).scrollPaddingTop) || 0;
  const goal = () => Math.max(0, el.getBoundingClientRect().top + scrollY - offset);
  const jump = (y) => window.scrollTo({ top: y, left: 0, behavior: "instant" });
  const start = scrollY;
  if (reduce || Math.abs(goal() - start) < 4) {
    jump(goal());
    return;
  }
  const dur = Math.min(1500, 500 + Math.abs(goal() - start) * 0.1);
  const t0 = performance.now();
  const stop = () => {
    scrollRun++;
    removeEventListener("wheel", stop);
    removeEventListener("touchstart", stop);
  };
  addEventListener("wheel", stop, { passive: true, once: true });
  addEventListener("touchstart", stop, { passive: true, once: true });
  (function step(now) {
    if (run !== scrollRun) return;
    const t = Math.min(1, (now - t0) / dur);
    const end = goal(); // re-measured every frame, so late layout changes can't leave us short
    jump(start + (end - start) * ease(t));
    if (t < 1) requestAnimationFrame(step);
    else {
      jump(goal());
      setTimeout(() => run === scrollRun && jump(goal()), 350); // settle after lazy content
      removeEventListener("wheel", stop);
      removeEventListener("touchstart", stop);
    }
  })(t0);
}

document.addEventListener("click", (e) => {
  const a = e.target.closest?.('a[href^="#"]');
  if (!a || e.defaultPrevented || e.metaKey || e.ctrlKey || e.shiftKey) return;
  const hash = a.getAttribute("href");
  if (hash.length < 2) return;
  const el = document.getElementById(a.dataset.scroll || hash.slice(1));
  if (!el) return;
  e.preventDefault();
  const wasOpen = root.classList.contains("menu-open");
  if (wasOpen) setMenu(false); // releases the scroll lock first
  // wait a beat after unlocking so the browser has a normal scrollable page to move
  setTimeout(() => {
    scrollToTarget(el);
    history.pushState(null, "", hash);
  }, wasOpen ? 120 : 0);
});

// ---------- scroll reveals ----------
$$(".stagger").forEach((group) => {
  [...group.children].forEach((child, i) => child.style.setProperty("--d", `${i * 0.09}s`));
});

const revealables = $$(".split, .reveal");
if ("IntersectionObserver" in window) {
  const io = new IntersectionObserver(
    (entries) => {
      entries.forEach((en) => {
        if (en.isIntersecting) {
          en.target.classList.add("in");
          io.unobserve(en.target);
        }
      });
    },
    { threshold: 0.15, rootMargin: "0px 0px -6% 0px" }
  );
  revealables.forEach((el) => io.observe(el));
} else {
  revealables.forEach((el) => el.classList.add("in"));
}

// ---------- scroll-fed effects: process timeline + about statement ----------
const clamp01 = (n) => Math.min(1, Math.max(0, n));
const stepsEl = $("#steps");
const stepItems = stepsEl ? $$("li", stepsEl) : [];

// split the about statement into words so they can light up one by one
const statement = $("#statement");
const words = [];
if (statement) {
  const wrap = (node) => {
    [...node.childNodes].forEach((n) => {
      if (n.nodeType === 3) {
        const frag = document.createDocumentFragment();
        n.textContent.split(/(\s+)/).forEach((part) => {
          if (!part) return;
          if (/^\s+$/.test(part)) return frag.append(part);
          const w = document.createElement("span");
          w.className = "w";
          w.textContent = part;
          words.push(w);
          frag.append(w);
        });
        n.replaceWith(frag);
      } else if (n.nodeType === 1) wrap(n);
    });
  };
  wrap(statement);
}

let litCount = -1;
function updateFx() {
  const vh = innerHeight;
  if (stepsEl) {
    const r = stepsEl.getBoundingClientRect();
    stepsEl.style.setProperty("--prog", clamp01((vh * 0.62 - r.top) / r.height).toFixed(4));
    stepItems.forEach((li) => li.classList.toggle("done", li.getBoundingClientRect().top < vh * 0.62));
  }
  if (words.length) {
    const r = statement.getBoundingClientRect();
    const p = clamp01((vh * 0.88 - r.top) / (r.height + vh * 0.4));
    const count = Math.round(p * words.length * 1.08);
    if (count !== litCount) {
      litCount = count;
      words.forEach((w, i) => w.classList.toggle("lit", i < count));
    }
  }
}
window.addEventListener("resize", updateFx);

// service rows light up as they pass the middle of the screen on touch devices (hover does it on desktop)
if (!window.matchMedia("(hover: hover)").matches && "IntersectionObserver" in window) {
  const lit = new IntersectionObserver(
    (entries) => entries.forEach((en) => en.target.classList.toggle("lit", en.isIntersecting)),
    { rootMargin: "-40% 0px -40% 0px" }
  );
  $$(".svc").forEach((el) => lit.observe(el));
}

// ---------- header state, progress bar ----------
const bar = $(".bar");
const progress = $(".progress");
let ticking = false;

function onScroll() {
  const max = root.scrollHeight - innerHeight;
  progress.style.setProperty("--p", max > 0 ? (scrollY / max).toFixed(4) : 0);
  bar.classList.toggle("scrolled", scrollY > 24);
  updateFx();
  ticking = false;
}
window.addEventListener(
  "scroll",
  () => {
    if (!ticking) {
      ticking = true;
      requestAnimationFrame(onScroll);
    }
  },
  { passive: true }
);
onScroll();

// ---------- hero: aurora follows the pointer ----------
const hero = $(".hero");
if (!reduce && hero) {
  hero.addEventListener("pointermove", (e) => {
    if (e.pointerType !== "mouse") return;
    const r = hero.getBoundingClientRect();
    hero.style.setProperty("--mx", (((e.clientX - r.left) / r.width) * 2 - 1).toFixed(3));
    hero.style.setProperty("--my", (((e.clientY - r.top) / r.height) * 2 - 1).toFixed(3));
  });
}

// ---------- magnetic buttons (mouse only) ----------
if (!reduce) {
  $$(".magnetic").forEach((el) => {
    el.addEventListener("pointermove", (e) => {
      if (e.pointerType !== "mouse") return;
      const r = el.getBoundingClientRect();
      const x = (e.clientX - r.left - r.width / 2) * 0.22;
      const y = (e.clientY - r.top - r.height / 2) * 0.3;
      el.style.transform = `translate(${x}px, ${y}px)`;
    });
    el.addEventListener("pointerleave", () => (el.style.transform = ""));
  });
}

// ---------- demo carousel: progress line + arrow buttons ----------
const rail = $("#rail");
if (rail) {
  const ui = $(".rail-ui");
  const updateRail = () => {
    const max = rail.scrollWidth - rail.clientWidth;
    const visible = rail.clientWidth / rail.scrollWidth;
    const p = max > 0 ? rail.scrollLeft / max : 0;
    // line shows how far through the rail you are, never shorter than the visible share
    ui.style.setProperty("--rp", (visible + (1 - visible) * p).toFixed(4));
  };
  rail.addEventListener("scroll", () => requestAnimationFrame(updateRail), { passive: true });
  window.addEventListener("resize", updateRail);
  updateRail();

  $$("[data-dir]", ui).forEach((btn) =>
    btn.addEventListener("click", () => {
      const card = rail.firstElementChild;
      const step = card.getBoundingClientRect().width + parseFloat(getComputedStyle(rail).columnGap || 0);
      rail.scrollBy({ left: Number(btn.dataset.dir) * step, behavior: reduce ? "auto" : "smooth" });
    })
  );
}

// ---------- tools: tooltips (hover, focus, tap) + text fallback if a logo file is missing ----------
if (window.matchMedia("(hover: hover)").matches) root.classList.add("can-hover");

const tools = $$(".tool");
function placeTip(btn) {
  const tip = $(".tip", btn);
  if (!tip) return;
  tip.style.setProperty("--tx", "0px");
  const r = tip.getBoundingClientRect();
  const edge = 10;
  let shift = 0;
  if (r.left < edge) shift = edge - r.left;
  else if (r.right > innerWidth - edge) shift = innerWidth - edge - r.right;
  tip.style.setProperty("--tx", `${shift.toFixed(1)}px`);
}
let tapTimer;
tools.forEach((btn) => {
  ["pointerenter", "focus"].forEach((ev) => btn.addEventListener(ev, () => placeTip(btn)));
  btn.addEventListener("click", () => {
    const open = btn.classList.contains("show");
    tools.forEach((b) => b.classList.remove("show"));
    clearTimeout(tapTimer);
    if (!open) {
      placeTip(btn);
      btn.classList.add("show");
      tapTimer = setTimeout(() => btn.classList.remove("show"), 2200);
    }
  });
  const img = $("img", btn);
  const fallback = () => {
    if (!img.isConnected) return;
    const t = document.createElement("span");
    t.className = "tool-text";
    t.textContent = btn.getAttribute("aria-label");
    btn.classList.add("tool--text");
    img.replaceWith(t);
  };
  img.addEventListener("error", fallback, { once: true });
  if (img.complete && img.naturalWidth === 0 && img.currentSrc) fallback();
});
document.addEventListener("click", (e) => {
  if (!e.target.closest?.(".tool")) tools.forEach((b) => b.classList.remove("show"));
});

// ---------- contact form: prepares an email draft, nothing is sent ----------
const form = $("#contact-form");
const note = $("#form-note");
const EMAIL = "divineimmanuel2020@gmail.com";

form?.addEventListener("submit", (e) => {
  e.preventDefault();
  const d = Object.fromEntries(new FormData(form));
  const body = [
    `Name: ${d.name}`,
    `Email: ${d.email}`,
    `Project type: ${d.type}`,
    "",
    d.message,
  ].join("\n");
  const subject = `Website enquiry from ${d.name}`;
  note.textContent = "Your email app should open with the enquiry ready to send. Nothing has been sent by this website.";
  location.href = `mailto:${EMAIL}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;
});

// ---------- go ----------
// Kick off the hero entrance, then tell the page JS loaded fine.
requestAnimationFrame(() => {
  $(".hero h1")?.classList.add("in");
  root.dataset.ready = "1";
});
