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
$$("a", menu).forEach((a) => a.addEventListener("click", () => setMenu(false)));
window.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && root.classList.contains("menu-open")) setMenu(false);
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

// ---------- header state, progress bar ----------
const bar = $(".bar");
const progress = $(".progress");
let ticking = false;

function onScroll() {
  const max = root.scrollHeight - innerHeight;
  progress.style.setProperty("--p", max > 0 ? (scrollY / max).toFixed(4) : 0);
  bar.classList.toggle("scrolled", scrollY > 24);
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
