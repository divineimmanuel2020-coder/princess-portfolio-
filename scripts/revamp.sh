#!/usr/bin/env bash
# One-shot site revamp. Run by the "Revamp site" GitHub Action (or: bash scripts/revamp.sh from the repo root).
# Overwrites index.html, styles.css, src/main.js, README.md and CLAUDE.md, removes the old files,
# then deletes itself so it can never overwrite your future edits by accident.
set -euo pipefail

for img in public/assets/princess-hero.webp public/assets/her-digital-playbook-preview.webp; do
  [ -f "$img" ] || { echo "Missing image: $img (run from the repo root)"; exit 1; }
done
mkdir -p src

cat > 'index.html' <<'__REVAMP_EOF__'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#fff7ec" />
    <title>Princess Immanuel — Web Designer &amp; Developer</title>
    <meta name="description" content="Princess Immanuel designs and builds beautiful, useful websites that help businesses show up with confidence." />
    <meta property="og:title" content="Princess Immanuel — Web Designer &amp; Developer" />
    <meta property="og:description" content="Beautiful, useful websites with personality. See the work and let's talk." />
    <meta property="og:type" content="website" />
    <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='18' fill='%2316110d'/%3E%3Ctext x='32' y='45' font-size='40' font-family='Georgia,serif' font-weight='700' text-anchor='middle' fill='%23ff5a36'%3EP%3C/text%3E%3C/svg%3E" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,400..800&family=Instrument+Serif:ital@0;1&display=swap" rel="stylesheet" />
    <link rel="preload" as="image" href="/assets/princess-hero.webp" />
    <link rel="stylesheet" href="/styles.css" />
    <script>
      document.documentElement.classList.add("js");
      setTimeout(function () {
        if (!document.documentElement.dataset.ready) document.documentElement.classList.remove("js");
      }, 2500);
    </script>
  </head>
  <body>
    <a class="skip" href="#work">Skip to content</a>
    <div class="progress" aria-hidden="true"></div>

    <header class="bar">
      <a class="logo" href="#top" aria-label="Princess Immanuel, back to top">Princess<span>.</span></a>
      <button class="menu-btn" type="button" aria-expanded="false" aria-controls="menu">
        <span class="menu-icon" aria-hidden="true"><i></i><i></i></span>
        <span class="menu-label">Menu</span>
      </button>
    </header>

    <nav class="menu" id="menu" aria-label="Main">
      <a class="big" style="--i:0" href="#work"><small>01</small>My work</a>
      <a class="big" style="--i:1" href="#services"><small>02</small>What I do</a>
      <a class="big" style="--i:2" href="#process"><small>03</small>How I work</a>
      <a class="big" style="--i:3" href="#about"><small>04</small>About me</a>
      <a class="big" style="--i:4" href="#faq"><small>05</small>FAQs</a>
      <a class="big hot" style="--i:5" href="#contact"><small>06</small>Let's talk <span aria-hidden="true">↗</span></a>
      <p class="menu-foot">
        <a href="mailto:divineimmanuel2020@gmail.com">divineimmanuel2020@gmail.com</a>
        <a href="https://linkedin.com/in/princess-immanuel-185426251" target="_blank" rel="noreferrer">LinkedIn ↗</a>
      </p>
    </nav>

    <main>
      <!-- HERO -->
      <section class="hero" id="top">
        <div class="blob b1" aria-hidden="true"></div>
        <div class="blob b2" aria-hidden="true"></div>
        <div class="blob b3" aria-hidden="true"></div>

        <div class="wrap hero-grid">
          <div class="hero-copy">
            <p class="chip"><i class="pulse"></i> Available for select projects</p>
            <h1 class="split">
              <span class="line"><span>Websites</span></span>
              <span class="line"><span>with <em>personality.</em></span></span>
            </h1>
            <p class="lead reveal" style="--d:.5s">
              I design and build beautiful, useful websites that help businesses show up with confidence and make a great first impression.
            </p>
            <div class="cta-row reveal" style="--d:.65s">
              <a class="btn magnetic" href="#work">See my work <span aria-hidden="true">↓</span></a>
              <a class="btn alt magnetic" href="#contact">Let's talk <span aria-hidden="true">↗</span></a>
            </div>
          </div>

          <div class="hero-art reveal" style="--d:.3s">
            <figure class="portrait tilt">
              <img src="/assets/princess-hero.webp" width="1199" height="1312" fetchpriority="high"
                   alt="Princess, web designer and developer, surrounded by website designs, code and the Figma, HTML, CSS, JavaScript and WordPress logos" />
            </figure>
            <svg class="badge" viewBox="0 0 200 200" aria-hidden="true">
              <defs><path id="ring" d="M100,100 m-78,0 a78,78 0 1,1 156,0 a78,78 0 1,1 -156,0" /></defs>
              <circle cx="100" cy="100" r="98" class="badge-bg" />
              <text class="badge-text"><textPath href="#ring" textLength="480" lengthAdjust="spacing">DESIGN ✳ DEVELOP ✳ INNOVATE ✳ DESIGN ✳ DEVELOP ✳ INNOVATE ✳</textPath></text>
            </svg>
            <span class="badge-p" aria-hidden="true">P.</span>
            <a class="sticker s1" href="#work">Live: Her Digital Playbook ↗</a>
            <span class="sticker s2">5 website demos ✳</span>
          </div>
        </div>
      </section>

      <div class="marquee" aria-hidden="true">
        <div class="marquee-track">
          <span>Design ✳ Develop ✳ Innovate ✳ Beautiful websites ✳ Made to work ✳ Good ideas live here ✳&nbsp;</span>
          <span>Design ✳ Develop ✳ Innovate ✳ Beautiful websites ✳ Made to work ✳ Good ideas live here ✳&nbsp;</span>
        </div>
      </div>

      <!-- WORK -->
      <section class="section" id="work">
        <div class="wrap">
          <p class="eyebrow reveal">Real project</p>
          <h2 class="split"><span class="line"><span>Made with <em>purpose.</em></span></span></h2>

          <article class="feature reveal">
            <div class="feature-copy">
              <p class="tag">Educational platform · Live</p>
              <h3>Her Digital Playbook</h3>
              <p>An educational resource platform for women, bringing useful information, articles, practical tools and opportunities into one digital home.</p>
              <ul class="ticks">
                <li>Articles and write-ups presented in a readable, organised way.</li>
                <li>Useful resources and free tools that are easy to discover.</li>
                <li>An approachable experience for visitors with different questions and levels of familiarity.</li>
              </ul>
              <p class="role"><b>My role:</b> created and developed the platform.</p>
              <a class="btn magnetic" href="https://herdigitalplaybook.com" target="_blank" rel="noreferrer">Visit live website <span aria-hidden="true">↗</span></a>
            </div>
            <div class="feature-art">
              <div class="phone tilt">
                <img src="/assets/her-digital-playbook-preview.webp" width="200" height="399" loading="lazy" alt="Her Digital Playbook on a phone, showing article cards about earning money online" />
              </div>
              <span class="sticker s3" aria-hidden="true">Built from scratch ✳</span>
            </div>
          </article>

          <div class="sub-head">
            <div>
              <p class="eyebrow reveal">Take a look around</p>
              <h2 class="split"><span class="line"><span>Five website demos.</span></span><span class="line"><span><em>Five different vibes.</em></span></span></h2>
            </div>
            <p class="sub-copy reveal">Interactive demos I built to show how I approach different kinds of businesses. Open one and click around. They are self-initiated studies, not client work, and carts, bookings and sign-ups are front-end only.</p>
          </div>

          <ul class="demos stagger">
            <li class="reveal">
              <a class="demo tilt" style="--c:var(--butter)" href="https://aura-skin-eight.vercel.app/" target="_blank" rel="noreferrer">
                <span class="demo-img"><img loading="lazy" width="1400" height="1750" src="https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=80" alt="AURA SKIN website demo" /><span class="demo-num">01</span><span class="demo-go" aria-hidden="true">↗</span></span>
                <span class="demo-body"><span class="tag">Skincare commerce</span><b>AURA SKIN</b><span>Rituals, refined. A calm editorial store with a clear path to checkout.</span></span>
              </a>
            </li>
            <li class="reveal">
              <a class="demo tilt" style="--c:var(--pink)" href="https://velvet-beauty-blush.vercel.app/#shades" target="_blank" rel="noreferrer">
                <span class="demo-img"><img loading="lazy" width="1400" height="1750" src="https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=80" alt="VELVET BEAUTY website demo" /><span class="demo-num">02</span><span class="demo-go" aria-hidden="true">↗</span></span>
                <span class="demo-body"><span class="tag">Cosmetics commerce</span><b>VELVET BEAUTY</b><span>Colour that feels like you. Shade exploration and expressive self-care.</span></span>
              </a>
            </li>
            <li class="reveal">
              <a class="demo tilt" style="--c:var(--mint)" href="https://estate-and-co.vercel.app/" target="_blank" rel="noreferrer">
                <span class="demo-img"><img loading="lazy" width="1400" height="1750" src="https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=900&q=80" alt="ESTATE &amp; CO. website demo" /><span class="demo-num">03</span><span class="demo-go" aria-hidden="true">↗</span></span>
                <span class="demo-body"><span class="tag">Property platform</span><b>ESTATE &amp; CO.</b><span>Find your next address. Homes and useful details take centre stage.</span></span>
              </a>
            </li>
            <li class="reveal">
              <a class="demo tilt" style="--c:var(--lilac)" href="https://atelier-noir-steel.vercel.app/" target="_blank" rel="noreferrer">
                <span class="demo-img"><img loading="lazy" width="1400" height="1750" src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=900&q=80" alt="ATELIER NOIR website demo" /><span class="demo-num">04</span><span class="demo-go" aria-hidden="true">↗</span></span>
                <span class="demo-body"><span class="tag">Fashion editorial</span><b>ATELIER NOIR</b><span>Form meets feeling. A collection-led storefront with an editorial eye.</span></span>
              </a>
            </li>
            <li class="reveal">
              <a class="demo tilt" style="--c:var(--peach)" href="https://flowspace-sand-gamma.vercel.app/#journal" target="_blank" rel="noreferrer">
                <span class="demo-img"><img loading="lazy" width="1400" height="1750" src="https://images.unsplash.com/photo-1558655146-d09347e92766?auto=format&fit=crop&w=900&q=80" alt="FLOWSPACE website demo" /><span class="demo-num">05</span><span class="demo-go" aria-hidden="true">↗</span></span>
                <span class="demo-body"><span class="tag">SaaS product</span><b>FLOWSPACE</b><span>Make room for momentum. A focused marketing site with a useful dashboard.</span></span>
              </a>
            </li>
            <li class="reveal">
              <a class="demo cta tilt" href="#contact">
                <span class="tag">Your turn</span>
                <span class="cta-big">Your idea could be <em>next.</em></span>
                <span class="demo-go" aria-hidden="true">↗</span>
              </a>
            </li>
          </ul>
        </div>
      </section>

      <!-- SERVICES -->
      <section class="section tint" id="services">
        <div class="wrap">
          <p class="eyebrow reveal">How I can help</p>
          <h2 class="split"><span class="line"><span>From first idea</span></span><span class="line"><span>to <em>finished website.</em></span></span></h2>
          <p class="sub-copy reveal">Start with the problem, then build the right answer. Whether you need a business website, an online store, a content platform or something more custom.</p>

          <ul class="services stagger">
            <li class="reveal svc" style="--c:var(--butter)">
              <span class="svc-n">01</span>
              <h3>Strategy &amp; structure</h3>
              <p>Turn a loose idea into a clear plan: who it is for, what visitors need to understand, and what action the site should drive.</p>
              <span class="chips"><span>Sitemaps</span><span>Content structure</span><span>User journeys</span></span>
            </li>
            <li class="reveal svc" style="--c:var(--pink)">
              <span class="svc-n">02</span>
              <h3>Visual direction &amp; interface design</h3>
              <p>A visual language that fits the brand and audience, carried consistently across layouts, type, imagery and details.</p>
              <span class="chips"><span>Brand-led design</span><span>Layouts</span><span>Typography</span></span>
            </li>
            <li class="reveal svc" style="--c:var(--lilac)">
              <span class="svc-n">03</span>
              <h3>Responsive front-end development</h3>
              <p>Approved designs become fast, working websites in HTML, CSS and JavaScript, with accessible patterns and useful interactions.</p>
              <span class="chips"><span>Responsive build</span><span>Forms &amp; navigation</span><span>Accessibility</span></span>
            </li>
            <li class="reveal svc" style="--c:var(--mint)">
              <span class="svc-n">04</span>
              <h3>Content, commerce &amp; platforms</h3>
              <p>Shape the journeys people use to browse information, discover products, explore listings or move through a service.</p>
              <span class="chips"><span>Resource discovery</span><span>Product browsing</span><span>Marketplaces</span></span>
            </li>
            <li class="reveal svc" style="--c:var(--peach)">
              <span class="svc-n">05</span>
              <h3>Integrations &amp; handover</h3>
              <p>Plan where a project needs data, media storage or email, test the key journeys, then launch and explain how to manage it.</p>
              <span class="chips"><span>Integration planning</span><span>Testing</span><span>Owner handover</span></span>
            </li>
          </ul>

          <div class="tools reveal">
            <p class="eyebrow">Tools I work with</p>
            <ul class="tool-list">
              <li>HTML</li><li>CSS</li><li>JavaScript</li><li>Figma</li><li>WordPress</li><li>GitHub</li><li>Vercel</li>
            </ul>
            <p class="fine">I can also plan around services like Supabase, Cloudinary and Resend when a project needs a database, media or email. Tools are chosen to fit the project; a tool being listed does not mean every project uses it.</p>
          </div>
        </div>
      </section>

      <!-- PROCESS -->
      <section class="section" id="process">
        <div class="wrap">
          <p class="eyebrow reveal">How I work</p>
          <h2 class="split"><span class="line"><span>A good result starts</span></span><span class="line"><span>with <em>good questions.</em></span></span></h2>
          <ol class="steps stagger">
            <li class="reveal"><span class="step-n">01</span><h3>Discovery</h3><p>Understand the business, audience, goals and practical requirements.</p></li>
            <li class="reveal"><span class="step-n">02</span><h3>Planning</h3><p>Shape the sitemap, content priorities and functional scope.</p></li>
            <li class="reveal"><span class="step-n">03</span><h3>Design</h3><p>Establish the visual language, page layouts and interaction patterns.</p></li>
            <li class="reveal"><span class="step-n">04</span><h3>Development</h3><p>Build the experience and integrate the agreed functionality.</p></li>
            <li class="reveal"><span class="step-n">05</span><h3>Quality check</h3><p>Check responsive behaviour, accessibility, content and key journeys.</p></li>
            <li class="reveal"><span class="step-n">06</span><h3>Launch &amp; handover</h3><p>Prepare deployment and explain how to manage the finished website.</p></li>
          </ol>
        </div>
      </section>

      <!-- ABOUT -->
      <section class="section about" id="about">
        <div class="wrap about-grid">
          <div>
            <p class="eyebrow reveal">About me</p>
            <h2 class="split"><span class="line"><span>Designing with curiosity.</span></span><span class="line"><span><em>Building with purpose.</em></span></span></h2>
          </div>
          <div class="about-copy reveal">
            <p>I'm Princess, an independent website designer and developer who enjoys turning ideas into clear, considered digital experiences. I care about the full picture: how a business presents itself, how people move through its website, and whether the next step feels simple.</p>
            <p>I built Her Digital Playbook, an educational platform for women, and I use self-initiated demos to explore how thoughtful design can work across industries, from skincare and fashion to property and software.</p>
          </div>
        </div>
        <div class="wrap">
          <ul class="values stagger">
            <li class="reveal"><b>Clarity</b><span>Make the important things easy to find, understand and act on.</span></li>
            <li class="reveal"><b>Character</b><span>Give every brand a visual voice that feels considered, not borrowed.</span></li>
            <li class="reveal"><b>Usefulness</b><span>Make interactions serve a purpose and support real people.</span></li>
          </ul>
        </div>
      </section>

      <!-- FAQ -->
      <section class="section tint" id="faq">
        <div class="wrap faq-wrap">
          <div>
            <p class="eyebrow reveal">Quick answers</p>
            <h2 class="split"><span class="line"><span>Got questions?</span></span><span class="line"><span><em>Here are some answers.</em></span></span></h2>
          </div>
          <div class="faq reveal">
            <details open><summary>What kind of websites do you build?<i aria-hidden="true"></i></summary><p>Business websites, online stores, editorial and content platforms, service websites, property experiences and product interfaces. The right structure depends on the business, its audience and the job the website needs to do.</p></details>
            <details><summary>Do you design for mobile?<i aria-hidden="true"></i></summary><p>Yes. Mobile is part of the design from the beginning, not an afterthought. Navigation, layout, readability, imagery and interactions should all feel considered on smaller screens.</p></details>
            <details><summary>Can you connect websites to other services?<i aria-hidden="true"></i></summary><p>When they support the project: email services, databases, media storage or payment providers, for example. Availability depends on the service, access, cost and scope.</p></details>
            <details><summary>What if I'm not sure exactly what I need?<i aria-hidden="true"></i></summary><p>That is a normal place to start. We clarify the business goal, the people the site must serve and the essential actions visitors should take, then shape the scope around those priorities.</p></details>
            <details><summary>How do revisions work?<i aria-hidden="true"></i></summary><p>Revision rounds and what they cover are agreed before work begins. That keeps feedback focused and the project within its planned scope.</p></details>
            <details><summary>How long does a website take?<i aria-hidden="true"></i></summary><p>It depends on the size, functionality, content readiness and feedback. I give a realistic schedule once the requirements are understood, rather than the same timeline for every project.</p></details>
            <details><summary>What happens after launch?<i aria-hidden="true"></i></summary><p>You get a handover that shows how to use the website and what ongoing care it needs. Maintenance, support and future improvements can be scoped separately.</p></details>
            <details><summary>How do we get started?<i aria-hidden="true"></i></summary><p>Send an enquiry with a little about your business, the website you have in mind, your priorities and any timing or budget guidance. We'll decide on a sensible next step from there.</p></details>
          </div>
        </div>
      </section>

      <!-- CONTACT -->
      <section class="section" id="contact">
        <div class="wrap">
          <div class="contact">
            <div class="contact-copy">
              <p class="eyebrow">Get in touch</p>
              <h2 class="split"><span class="line"><span>Have a website</span></span><span class="line"><span>in mind? <em>Let's talk.</em></span></span></h2>
              <p class="lead">Tell me what you need and I'll take a look. We can work out the best next step together.</p>
              <p class="contact-links">
                <a href="mailto:divineimmanuel2020@gmail.com">divineimmanuel2020@gmail.com</a>
                <a href="https://linkedin.com/in/princess-immanuel-185426251" target="_blank" rel="noreferrer">LinkedIn ↗</a>
              </p>
            </div>
            <form class="form" id="contact-form">
              <label>Your name<input name="name" required autocomplete="name" placeholder="How should I address you?" /></label>
              <label>Email address<input name="email" type="email" required autocomplete="email" placeholder="you@example.com" /></label>
              <label>What do you need?
                <select name="type" required>
                  <option value="">Choose a website type</option>
                  <option>Business website</option>
                  <option>Online store</option>
                  <option>Portfolio / personal brand</option>
                  <option>Blog / content platform</option>
                  <option>Web application</option>
                  <option>Something else</option>
                </select>
              </label>
              <label>Tell me about the project<textarea name="message" required rows="4" placeholder="The idea, the audience, what you want it to achieve…"></textarea></label>
              <button class="btn hot magnetic" type="submit">Open email draft <span aria-hidden="true">↗</span></button>
              <p class="fine" id="form-note" aria-live="polite">This opens a draft in your email app. Nothing is sent or stored by this website.</p>
            </form>
          </div>
        </div>
      </section>
    </main>

    <footer class="footer">
      <div class="wrap foot">
        <a class="logo" href="#top">Princess<span>.</span></a>
        <span>Independent by design. Thoughtful by nature.</span>
        <span>© <span id="year">2026</span> Princess Immanuel</span>
      </div>
    </footer>

    <script type="module" src="/src/main.js"></script>
  </body>
</html>
__REVAMP_EOF__
echo "wrote index.html"

cat > 'styles.css' <<'__REVAMP_EOF__'
/* ==========================================================
   Princess Immanuel — portfolio
   Fluid by design: sizes use clamp(), layouts use auto-fit grids.
   There are intentionally no media queries in this file.
   (Reduced motion is handled in main.js, which adds .rm to <html>.)
   ========================================================== */

:root {
  --ink: #16110d;
  --cream: #fff7ec;
  --paper: #fffdf8;
  --coral: #ff5a36;
  --cobalt: #3b3bff;
  --lilac: #d6c8ff;
  --butter: #ffd43b;
  --pink: #ffb8dc;
  --mint: #bff0d4;
  --peach: #ffcfb8;

  --pad: clamp(1.1rem, 5vw, 4.5rem);
  --max: 80rem;
  --r: clamp(1.1rem, 2.6vw, 1.75rem);
  --ease: cubic-bezier(0.2, 0.9, 0.2, 1);
  --display: "Bricolage Grotesque", system-ui, -apple-system, "Segoe UI", sans-serif;
  --serif: "Instrument Serif", Georgia, "Times New Roman", serif;
}

*, *::before, *::after { box-sizing: border-box; }

html {
  scroll-behavior: smooth;
  scroll-padding-top: 6rem;
  -webkit-text-size-adjust: 100%;
}
html.menu-open { overflow: hidden; }

body {
  margin: 0;
  font-family: var(--display);
  font-size: clamp(1rem, 0.95rem + 0.25vw, 1.15rem);
  line-height: 1.6;
  color: var(--ink);
  background: var(--cream);
  overflow-x: clip;
}

/* soft paper grain */
body::before {
  content: "";
  position: fixed;
  inset: 0;
  z-index: 100;
  pointer-events: none;
  opacity: 0.07;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='160' height='160'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.9' numOctaves='2' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
}

img, svg { display: block; max-width: 100%; }
img { height: auto; }
a { color: inherit; }
h1, h2, h3, p, ul, ol, figure { margin: 0; padding: 0; }
ul, ol { list-style: none; }
button, input, select, textarea { font: inherit; color: inherit; }

:focus-visible {
  outline: 3px solid var(--cobalt);
  outline-offset: 3px;
  border-radius: 0.4rem;
}

.skip {
  position: fixed;
  left: 1rem;
  top: -4rem;
  z-index: 200;
  background: var(--ink);
  color: var(--cream);
  padding: 0.7rem 1.1rem;
  border-radius: 99px;
  transition: top 0.2s;
}
.skip:focus { top: 1rem; }

.wrap { width: min(100% - 2 * var(--pad), var(--max)); margin-inline: auto; }

/* ---------- type ---------- */
h1, h2 {
  font-weight: 800;
  letter-spacing: -0.045em;
  line-height: 0.96;
  text-wrap: balance;
}
h1 { font-size: clamp(2.6rem, 4.4vw + 1.5rem, 6.6rem); }
h2 { font-size: clamp(2.1rem, 4.6vw + 0.9rem, 4.6rem); }
h3 { font-size: clamp(1.25rem, 2.6vw, 1.7rem); letter-spacing: -0.03em; line-height: 1.1; }

em {
  font-family: var(--serif);
  font-style: italic;
  font-weight: 400;
  font-size: 1.08em;
  letter-spacing: -0.02em;
  color: var(--cobalt);
}
h1 em { color: var(--coral); }

.eyebrow {
  display: inline-flex;
  align-items: center;
  gap: 0.6rem;
  font-size: 0.8rem;
  font-weight: 700;
  letter-spacing: 0.14em;
  text-transform: uppercase;
  margin-bottom: 1.1rem;
}
.eyebrow::before {
  content: "";
  width: 1.8rem;
  height: 2px;
  background: currentColor;
}

.lead { font-size: clamp(1.1rem, 1rem + 0.7vw, 1.45rem); line-height: 1.5; max-width: 38rem; }
.sub-copy { max-width: 36rem; font-size: clamp(1.02rem, 1rem + 0.3vw, 1.2rem); opacity: 0.85; }
.fine { font-size: 0.9rem; opacity: 0.7; line-height: 1.5; }
.tag { font-size: 0.75rem; font-weight: 700; letter-spacing: 0.12em; text-transform: uppercase; opacity: 0.7; }

/* ---------- reveal system (only active when JS runs) ---------- */
.line { display: block; overflow: hidden; padding: 0.04em 0.1em 0.16em; margin: -0.04em -0.1em -0.16em; }
.line > span { display: inline-block; }
.line:nth-child(2) > span { --i: 1; }
.line:nth-child(3) > span { --i: 2; }

.js .split .line > span {
  transform: translateY(118%) rotate(4deg);
  transform-origin: left bottom;
  transition: transform 1.1s var(--ease) calc(var(--d, 0s) + var(--i, 0) * 0.12s);
}
.js .split.in .line > span { transform: none; }

.js .reveal {
  opacity: 0;
  transform: translateY(2.5rem) scale(0.98);
  transition: opacity 0.9s ease var(--d, 0s), transform 0.9s var(--ease) var(--d, 0s);
}
.js .reveal.in { opacity: 1; transform: none; }

/* ---------- progress + header ---------- */
.progress {
  position: fixed;
  inset: 0 0 auto 0;
  height: 4px;
  z-index: 90;
  background: linear-gradient(90deg, var(--coral), var(--butter), var(--cobalt));
  transform: scaleX(var(--p, 0));
  transform-origin: left;
}

.bar {
  position: fixed;
  inset: 0.75rem var(--pad) auto var(--pad);
  z-index: 60;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  padding: 0.45rem 0.5rem 0.45rem 1.2rem;
  border-radius: 99px;
  border: 2px solid transparent;
  transition: background 0.4s, border-color 0.4s, box-shadow 0.4s, color 0.4s;
}
.bar.scrolled {
  background: color-mix(in srgb, var(--cream) 82%, transparent);
  -webkit-backdrop-filter: blur(14px);
  backdrop-filter: blur(14px);
  border-color: var(--ink);
  box-shadow: 0 0.35rem 0 var(--ink);
}
.menu-open .bar { color: var(--cream); background: transparent; border-color: transparent; box-shadow: none; -webkit-backdrop-filter: none; backdrop-filter: none; }

.logo {
  font-weight: 800;
  font-size: 1.35rem;
  letter-spacing: -0.04em;
  text-decoration: none;
}
.logo span { color: var(--coral); }

.menu-btn {
  display: inline-flex;
  align-items: center;
  gap: 0.7rem;
  cursor: pointer;
  background: var(--ink);
  color: var(--cream);
  border: 2px solid var(--ink);
  border-radius: 99px;
  padding: 0.6rem 1.15rem 0.6rem 1rem;
  font-weight: 700;
  transition: background 0.3s, transform 0.3s var(--ease), color 0.3s;
}
.menu-btn:hover { background: var(--coral); border-color: var(--coral); transform: scale(1.05); }
.menu-open .menu-btn { background: var(--cream); color: var(--ink); border-color: var(--cream); }
.menu-icon { position: relative; width: 1.1rem; height: 0.7rem; }
.menu-icon i {
  position: absolute;
  left: 0;
  right: 0;
  height: 2px;
  background: currentColor;
  border-radius: 2px;
  transition: transform 0.5s var(--ease), top 0.5s var(--ease);
}
.menu-icon i:first-child { top: 0; }
.menu-icon i:last-child { top: calc(100% - 2px); }
.menu-open .menu-icon i:first-child { top: calc(50% - 1px); transform: rotate(45deg); }
.menu-open .menu-icon i:last-child { top: calc(50% - 1px); transform: rotate(-45deg); }

/* ---------- full-screen menu ---------- */
.menu {
  position: fixed;
  inset: 0;
  z-index: 50;
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 6rem var(--pad) 2rem;
  background: var(--ink);
  color: var(--cream);
  overflow: auto;
  visibility: hidden;
  clip-path: circle(0% at calc(100% - 4rem) 2.4rem);
  transition: clip-path 0.9s cubic-bezier(0.7, 0, 0.2, 1), visibility 0s 0.9s;
}
.menu-open .menu {
  visibility: visible;
  clip-path: circle(150% at calc(100% - 4rem) 2.4rem);
  transition: clip-path 0.9s cubic-bezier(0.7, 0, 0.2, 1), visibility 0s;
}
.menu .big {
  display: flex;
  align-items: baseline;
  gap: 1rem;
  width: fit-content;
  max-width: 100%;
  font-size: clamp(2.2rem, 9vw, 5.6rem);
  font-weight: 800;
  letter-spacing: -0.045em;
  line-height: 1.12;
  text-decoration: none;
  opacity: 0;
  transform: translateY(1.5rem);
  transition: opacity 0.4s, transform 0.4s, color 0.3s, padding 0.4s var(--ease);
}
.menu-open .menu .big {
  opacity: 1;
  transform: none;
  transition: opacity 0.7s ease calc(0.3s + var(--i) * 0.07s), transform 0.8s var(--ease) calc(0.3s + var(--i) * 0.07s), color 0.3s, padding 0.4s var(--ease);
}
.menu .big small { font-size: 0.9rem; font-weight: 600; letter-spacing: 0.08em; color: var(--butter); min-width: 2rem; }
.menu .big:hover { color: var(--coral); padding-left: 1rem; }
.menu .big.hot { color: var(--butter); }
.menu .big.hot:hover { color: var(--coral); }
.menu-foot { display: flex; flex-wrap: wrap; gap: 0.5rem 2rem; margin-top: 2rem; font-size: 1.05rem; opacity: 0.8; }

/* ---------- buttons, chips ---------- */
.btn {
  display: inline-flex;
  align-items: center;
  gap: 0.6rem;
  padding: 0.95rem 1.5rem;
  font-weight: 700;
  text-decoration: none;
  cursor: pointer;
  background: var(--ink);
  color: var(--cream);
  border: 2px solid var(--ink);
  border-radius: 99px;
  box-shadow: 0 0.3rem 0 var(--coral);
  transition: background 0.3s, color 0.3s, box-shadow 0.3s, translate 0.15s;
}
.btn span { display: inline-block; transition: transform 0.4s var(--ease); }
.btn:hover { background: var(--coral); color: var(--ink); box-shadow: 0 0.5rem 0 var(--ink); }
.btn:hover span { transform: rotate(45deg) scale(1.2); }
.btn:active { box-shadow: 0 0 0 var(--ink); translate: 0 0.3rem; }
.btn.alt { background: var(--paper); color: var(--ink); box-shadow: 0 0.3rem 0 var(--ink); }
.btn.alt:hover { background: var(--butter); }
.btn.hot { background: var(--coral); color: var(--ink); border-color: var(--cream); box-shadow: 0 0.3rem 0 var(--butter); }
.btn.hot:hover { background: var(--butter); box-shadow: 0 0.5rem 0 var(--cream); }

.cta-row { display: flex; flex-wrap: wrap; gap: 1rem 1.25rem; margin-top: 2rem; }

.chip {
  display: inline-flex;
  align-items: center;
  gap: 0.6rem;
  padding: 0.5rem 1rem;
  margin-bottom: 1.5rem;
  font-size: 0.9rem;
  font-weight: 600;
  background: var(--paper);
  border: 2px solid var(--ink);
  border-radius: 99px;
}
.pulse {
  width: 0.7rem;
  aspect-ratio: 1;
  border-radius: 50%;
  background: #1bbf6a;
  box-shadow: 0 0 0 0 rgba(27, 191, 106, 0.6);
  animation: pulse 1.8s infinite;
}
@keyframes pulse { to { box-shadow: 0 0 0 0.8rem rgba(27, 191, 106, 0); } }

/* ---------- hero ---------- */
.hero {
  position: relative;
  min-height: 100vh;
  min-height: 100svh;
  display: grid;
  grid-template-columns: minmax(0, 1fr);
  align-items: center;
  padding-block: 7.5rem 5rem;
  overflow: clip;
}
.hero-grid {
  position: relative;
  z-index: 1;
  display: flex;
  flex-wrap: wrap;
  gap: clamp(2.5rem, 6vw, 4rem);
  align-items: center;
}
.hero-copy { flex: 1.35 1 min(100%, 26rem); min-width: 0; }
.hero-art { flex: 1 1 min(100%, 22rem); min-width: 0; }
.hero-copy .lead { margin-top: 1.75rem; }

.blob {
  position: absolute;
  z-index: 0;
  aspect-ratio: 1;
  opacity: 0.85;
  animation: morph 16s ease-in-out infinite alternate;
  translate: calc(var(--mx, 0) * var(--k, 30) * 1px) calc(var(--my, 0) * var(--k, 30) * 1px);
  transition: translate 0.9s var(--ease);
}
.b1 { --k: -40; width: clamp(14rem, 42vw, 34rem); background: var(--lilac); top: -6%; right: -8%; }
.b2 { --k: 55; width: clamp(12rem, 34vw, 28rem); background: var(--butter); bottom: -12%; left: -8%; animation-duration: 20s; animation-delay: -6s; }
.b3 { --k: -25; width: clamp(8rem, 20vw, 16rem); background: var(--pink); bottom: 6%; right: 6%; animation-duration: 12s; opacity: 0.7; }

@keyframes morph {
  0%   { border-radius: 42% 58% 60% 40% / 45% 40% 60% 55%; transform: rotate(0) scale(1); }
  50%  { border-radius: 62% 38% 35% 65% / 55% 62% 38% 45%; transform: rotate(28deg) scale(1.1); }
  100% { border-radius: 38% 62% 55% 45% / 62% 40% 60% 38%; transform: rotate(-16deg) scale(0.94); }
}

.hero-art { position: relative; max-width: 30rem; margin-inline: auto; padding: 1rem 1.6rem 1.5rem; }
.portrait {
  background: #fff;
  border: 2px solid var(--ink);
  border-radius: var(--r);
  box-shadow: 0.9rem 0.9rem 0 var(--coral);
  overflow: hidden;
  rotate: 2.5deg;
  animation: float 7s ease-in-out infinite;
}
@keyframes float { 50% { translate: 0 -0.8rem; } }

.badge {
  position: absolute;
  top: -0.4rem;
  left: 0;
  width: clamp(5.5rem, 22vw, 8rem);
  animation: spin 16s linear infinite;
}
.badge-bg { fill: var(--butter); stroke: var(--ink); stroke-width: 2; }
.badge-text { font-family: var(--display); font-weight: 800; font-size: 17px; letter-spacing: 0.02em; fill: var(--ink); }
.badge-p {
  position: absolute;
  top: calc(-0.4rem + clamp(5.5rem, 22vw, 8rem) / 2);
  left: calc(clamp(5.5rem, 22vw, 8rem) / 2);
  translate: -50% -50%;
  font-weight: 800;
  font-size: clamp(1.4rem, 5vw, 2rem);
  letter-spacing: -0.05em;
}
@keyframes spin { to { rotate: 360deg; } }

.sticker {
  position: absolute;
  z-index: 2;
  padding: 0.55rem 0.95rem;
  font-size: 0.85rem;
  font-weight: 700;
  text-decoration: none;
  white-space: nowrap;
  background: var(--paper);
  border: 2px solid var(--ink);
  border-radius: 99px;
  box-shadow: 0.25rem 0.25rem 0 var(--ink);
  animation: wobble 5s ease-in-out infinite;
}
.s1 { right: 0.6rem; top: -0.3rem; background: var(--lilac); --a: 4deg; }
.s2 { left: 0; bottom: 8%; background: var(--butter); --a: -5deg; animation-delay: -2s; }
.s3 { left: 50%; bottom: -0.5rem; translate: -50% 0; background: var(--butter); --a: -3deg; }
a.sticker:hover { background: var(--coral); }
@keyframes wobble { 0%, 100% { rotate: var(--a, 3deg); } 50% { rotate: calc(var(--a, 3deg) * -1); } }

/* ---------- marquee ---------- */
.marquee {
  overflow: hidden;
  background: var(--butter);
  border-block: 2px solid var(--ink);
  padding-block: 0.9rem;
  rotate: -1.4deg;
  scale: 1.06;
  margin-block: 1.2rem;
}
main { overflow-x: clip; }
.marquee-track { display: flex; width: max-content; animation: slide 30s linear infinite; }
.marquee:hover .marquee-track { animation-play-state: paused; }
.marquee-track span {
  font-size: clamp(1.5rem, 5vw, 3.2rem);
  font-weight: 800;
  letter-spacing: -0.03em;
  text-transform: uppercase;
  white-space: nowrap;
}
@keyframes slide { to { transform: translateX(-50%); } }

/* ---------- sections ---------- */
.section { padding-block: clamp(4.5rem, 11vw, 9rem); }
.tint { background: var(--paper); border-block: 2px solid var(--ink); }
.section h2 { margin-bottom: 1.5rem; }

/* tilt helper (set by main.js) */
.tilt {
  transform: perspective(900px) rotateX(var(--rx, 0deg)) rotateY(var(--ry, 0deg));
  transition: transform 0.3s var(--ease), box-shadow 0.3s;
}

/* ---------- featured project ---------- */
.feature {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 20rem), 1fr));
  gap: clamp(1.5rem, 5vw, 4rem);
  align-items: center;
  margin-top: 2.5rem;
  padding: clamp(1.4rem, 5vw, 4rem);
  background: var(--pink);
  border: 2px solid var(--ink);
  border-radius: calc(var(--r) * 1.4);
  box-shadow: 0.7rem 0.7rem 0 var(--ink);
}
.feature-copy { display: grid; gap: 1.1rem; justify-items: start; }
.feature-copy h3 { font-size: clamp(2rem, 6vw, 4rem); font-weight: 800; letter-spacing: -0.045em; line-height: 0.98; }
.feature-copy p { max-width: 34rem; }
.ticks { display: grid; gap: 0.6rem; }
.ticks li { position: relative; padding-left: 1.9rem; }
.ticks li::before {
  content: "✳";
  position: absolute;
  left: 0;
  color: var(--coral);
  font-weight: 800;
}
.feature-art { position: relative; display: grid; place-items: center; padding-bottom: 1.5rem; }
.phone {
  width: clamp(9.5rem, 42vw, 12.5rem);
  border: 0.6rem solid var(--ink);
  border-radius: 2.1rem;
  overflow: hidden;
  background: var(--ink);
  box-shadow: 0.8rem 0.8rem 0 var(--butter);
  rotate: -4deg;
  animation: float 8s ease-in-out infinite;
}

.sub-head {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 22rem), 1fr));
  gap: 1.5rem 3rem;
  align-items: end;
  margin-top: clamp(4rem, 9vw, 7rem);
  margin-bottom: 2.5rem;
}
.sub-head h2 { margin-bottom: 0; font-size: clamp(2rem, 3.6vw + 1rem, 3.9rem); }

/* ---------- demos ---------- */
.demos {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 19rem), 1fr));
  gap: clamp(1.1rem, 2.5vw, 1.75rem);
}
.demo {
  display: flex;
  flex-direction: column;
  height: 100%;
  text-decoration: none;
  background: var(--c);
  border: 2px solid var(--ink);
  border-radius: var(--r);
  overflow: hidden;
  box-shadow: 0.4rem 0.4rem 0 var(--ink);
}
.demo:hover, .demo:focus-visible { box-shadow: 0.8rem 0.8rem 0 var(--ink); }
.demo-img { position: relative; display: block; aspect-ratio: 4 / 5; overflow: hidden; border-bottom: 2px solid var(--ink); background: var(--c); }
.demo-img img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.9s var(--ease); }
.demo:hover .demo-img img { transform: scale(1.1) rotate(0.8deg); }
.demo-num {
  position: absolute;
  top: 0.8rem;
  left: 0.8rem;
  padding: 0.2rem 0.7rem;
  font-size: 0.8rem;
  font-weight: 800;
  background: var(--cream);
  border: 2px solid var(--ink);
  border-radius: 99px;
}
.demo-go {
  position: absolute;
  right: 0.8rem;
  bottom: 0.8rem;
  display: grid;
  place-items: center;
  width: 3rem;
  aspect-ratio: 1;
  font-size: 1.3rem;
  color: var(--cream);
  background: var(--ink);
  border-radius: 50%;
  transition: transform 0.45s var(--ease), background 0.3s;
}
.demo:hover .demo-go { transform: rotate(45deg) scale(1.15); background: var(--coral); color: var(--ink); }
.demo-body { display: grid; gap: 0.35rem; padding: 1.1rem 1.25rem 1.4rem; line-height: 1.45; }
.demo-body b { font-size: 1.5rem; font-weight: 800; letter-spacing: -0.04em; line-height: 1.1; }

/* closing call-to-action card in the demo grid */
.demo.cta { justify-content: space-between; padding: clamp(1.4rem, 3vw, 2rem); min-height: 22rem; background: var(--coral); }
.demo.cta .cta-big { font-size: clamp(2.2rem, 5vw, 3.4rem); font-weight: 800; letter-spacing: -0.05em; line-height: 0.98; }
.demo.cta .cta-big em { color: var(--cream); }
.demo.cta .demo-go { position: static; width: 3.6rem; background: var(--ink); }

/* ---------- services ---------- */
.services {
  display: flex;
  flex-wrap: wrap;
  gap: clamp(1.1rem, 2.5vw, 1.75rem);
  margin-top: 3rem;
}
.svc {
  flex: 1 1 min(100%, 19rem);
  position: relative;
  display: grid;
  align-content: start;
  gap: 0.9rem;
  padding: clamp(1.4rem, 3vw, 2rem);
  background: var(--c);
  border: 2px solid var(--ink);
  border-radius: var(--r);
  box-shadow: 0.35rem 0.35rem 0 var(--ink);
}
.svc.in { transition: transform 0.4s var(--ease), box-shadow 0.4s; }
.svc.in:hover { transform: translateY(-0.5rem) rotate(-0.8deg); box-shadow: 0.7rem 0.9rem 0 var(--ink); }
.svc-n { font-family: var(--serif); font-style: italic; font-size: 2.6rem; line-height: 1; }
.chips { display: flex; flex-wrap: wrap; gap: 0.5rem; margin-top: 0.4rem; }
.chips span {
  padding: 0.25rem 0.75rem;
  font-size: 0.82rem;
  font-weight: 600;
  background: rgba(255, 255, 255, 0.65);
  border: 1.5px solid var(--ink);
  border-radius: 99px;
}

.tools { margin-top: clamp(3rem, 7vw, 5rem); }
.tool-list { display: flex; flex-wrap: wrap; gap: 0.7rem; margin-bottom: 1.1rem; }
.tool-list li {
  padding: 0.55rem 1.2rem;
  font-weight: 700;
  background: var(--cream);
  border: 2px solid var(--ink);
  border-radius: 99px;
  transition: background 0.25s, transform 0.4s var(--ease);
}
.tool-list li:hover { background: var(--butter); transform: translateY(-0.3rem) rotate(-3deg); }
.tools .fine { max-width: 40rem; }

/* ---------- process ---------- */
.steps {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 19rem), 1fr));
  gap: clamp(1.5rem, 3vw, 2.5rem) clamp(1.25rem, 3vw, 2rem);
  margin-top: 3rem;
}
.steps li { display: grid; gap: 0.6rem; align-content: start; padding-top: 1.1rem; border-top: 3px solid var(--ink); }
.step-n {
  font-size: clamp(3.4rem, 8vw, 5.5rem);
  font-weight: 800;
  letter-spacing: -0.06em;
  line-height: 0.9;
  color: transparent;
  -webkit-text-stroke: 2px var(--ink);
  transition: color 0.4s, transform 0.5s var(--ease);
  width: fit-content;
}
.steps li:hover .step-n { color: var(--coral); transform: translateX(0.6rem) rotate(-3deg); }
.steps p { max-width: 20rem; opacity: 0.85; }

/* ---------- about ---------- */
.about-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 22rem), 1fr));
  gap: 2rem clamp(2rem, 6vw, 5rem);
  align-items: end;
}
.about-copy { display: grid; gap: 1.1rem; max-width: 36rem; }
.values {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 15rem), 1fr));
  gap: clamp(1.1rem, 2.5vw, 1.75rem);
  margin-top: clamp(3rem, 7vw, 5rem);
}
.values li {
  display: grid;
  gap: 0.6rem;
  padding: clamp(1.4rem, 3vw, 2rem);
  background: var(--ink);
  color: var(--cream);
  border-radius: var(--r);
  transition: background 0.4s, color 0.4s, transform 0.5s var(--ease);
}
.values li:nth-child(1):hover { background: var(--coral); color: var(--ink); }
.values li:nth-child(2):hover { background: var(--butter); color: var(--ink); }
.values li:nth-child(3):hover { background: var(--lilac); color: var(--ink); }
.values b { font-size: clamp(1.8rem, 4vw, 2.6rem); font-weight: 800; letter-spacing: -0.045em; line-height: 1; }
.values li > span { opacity: 0.85; }

/* ---------- faq ---------- */
.faq-wrap {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 24rem), 1fr));
  gap: 2.5rem clamp(2rem, 6vw, 5rem);
  align-items: start;
}
.faq { display: grid; gap: 0.85rem; }
.faq details {
  background: var(--cream);
  border: 2px solid var(--ink);
  border-radius: var(--r);
  transition: background 0.3s, box-shadow 0.3s;
}
.faq details[open] { background: var(--butter); box-shadow: 0.3rem 0.3rem 0 var(--ink); }
.faq summary {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  padding: 1.1rem 1.3rem;
  font-weight: 700;
  font-size: clamp(1.02rem, 1rem + 0.3vw, 1.2rem);
  line-height: 1.3;
  cursor: pointer;
  list-style: none;
}
.faq summary::-webkit-details-marker { display: none; }
.faq summary i {
  position: relative;
  flex: none;
  width: 1.8rem;
  aspect-ratio: 1;
  border: 2px solid var(--ink);
  border-radius: 50%;
  transition: transform 0.5s var(--ease), background 0.3s;
}
.faq summary i::before, .faq summary i::after {
  content: "";
  position: absolute;
  inset: 50% 22%;
  height: 2px;
  margin-top: -1px;
  background: var(--ink);
}
.faq summary i::after { transform: rotate(90deg); transition: transform 0.5s var(--ease); }
.faq details[open] summary i { transform: rotate(180deg); background: var(--cream); }
.faq details[open] summary i::after { transform: rotate(0); }
.faq details p { padding: 0 1.3rem 1.3rem; max-width: 40rem; animation: drop 0.5s var(--ease); }
@keyframes drop { from { opacity: 0; transform: translateY(-0.6rem); } }

/* ---------- contact ---------- */
.contact {
  position: relative;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 22rem), 1fr));
  gap: 2.5rem clamp(2rem, 5vw, 4rem);
  padding: clamp(1.5rem, 5vw, 4.5rem);
  color: var(--cream);
  background: var(--ink);
  border-radius: calc(var(--r) * 1.6);
  overflow: hidden;
}
.contact::before {
  content: "";
  position: absolute;
  width: clamp(14rem, 36vw, 26rem);
  aspect-ratio: 1;
  right: -8%;
  top: -18%;
  background: var(--cobalt);
  opacity: 0.55;
  filter: blur(30px);
  animation: morph 14s ease-in-out infinite alternate;
  pointer-events: none;
}
.contact > * { position: relative; }
.contact em { color: var(--butter); }
.contact .eyebrow { color: var(--butter); }
.contact-copy { display: grid; align-content: start; gap: 1.5rem; }
.contact-copy h2, .contact-copy .eyebrow { margin-bottom: 0; }
.contact-links { display: grid; gap: 0.4rem; font-size: clamp(0.92rem, 4.3vw, 1.5rem); font-weight: 700; }
.contact-links a { width: fit-content; text-decoration-thickness: 2px; text-underline-offset: 0.3rem; overflow-wrap: anywhere; transition: color 0.25s; }
.contact-links a:hover { color: var(--butter); }

.form { display: grid; gap: 1rem; align-content: start; }
.form label { display: grid; gap: 0.4rem; font-size: 0.85rem; font-weight: 700; letter-spacing: 0.04em; }
.form input, .form select, .form textarea {
  width: 100%;
  padding: 0.85rem 1rem;
  color: var(--cream);
  background: rgba(255, 255, 255, 0.08);
  border: 2px solid rgba(255, 247, 236, 0.35);
  border-radius: 1rem;
  font-weight: 500;
  letter-spacing: 0;
  transition: border-color 0.25s, background 0.25s;
}
.form select option { color: var(--ink); }
.form textarea { resize: vertical; min-height: 7rem; }
.form ::placeholder { color: rgba(255, 247, 236, 0.5); }
.form input:hover, .form select:hover, .form textarea:hover { border-color: rgba(255, 247, 236, 0.7); }
.form input:focus-visible, .form select:focus-visible, .form textarea:focus-visible { outline: none; border-color: var(--butter); background: rgba(255, 255, 255, 0.14); }
.form .btn { justify-self: start; }

/* ---------- footer ---------- */
.footer { padding-block: 2rem 2.5rem; }
.foot { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 0.75rem 2rem; font-size: 0.95rem; }

/* ---------- reduced motion (class added by main.js) ---------- */
.rm { scroll-behavior: auto; }
.rm *, .rm *::before, .rm *::after {
  animation: none !important;
  transition-duration: 0.01ms !important;
  transition-delay: 0s !important;
  scroll-behavior: auto !important;
}
.rm .reveal, .rm .split .line > span { opacity: 1 !important; transform: none !important; }
.rm.js .marquee-track { transform: none; }
__REVAMP_EOF__
echo "wrote styles.css"

cat > 'src/main.js' <<'__REVAMP_EOF__'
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

// ---------- header state, progress bar, hero parallax ----------
const bar = $(".bar");
const progress = $(".progress");
const hero = $(".hero");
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

if (!reduce && hero) {
  hero.addEventListener("pointermove", (e) => {
    const r = hero.getBoundingClientRect();
    hero.style.setProperty("--mx", (((e.clientX - r.left) / r.width) * 2 - 1).toFixed(3));
    hero.style.setProperty("--my", (((e.clientY - r.top) / r.height) * 2 - 1).toFixed(3));
  });
}

// ---------- magnetic buttons + card tilt (mouse only) ----------
if (!reduce) {
  $$(".magnetic").forEach((el) => {
    el.addEventListener("pointermove", (e) => {
      if (e.pointerType !== "mouse") return;
      const r = el.getBoundingClientRect();
      const x = (e.clientX - r.left - r.width / 2) * 0.25;
      const y = (e.clientY - r.top - r.height / 2) * 0.35;
      el.style.transform = `translate(${x}px, ${y}px)`;
    });
    el.addEventListener("pointerleave", () => (el.style.transform = ""));
  });

  $$(".tilt").forEach((el) => {
    el.addEventListener("pointermove", (e) => {
      if (e.pointerType !== "mouse") return;
      const r = el.getBoundingClientRect();
      const px = (e.clientX - r.left) / r.width - 0.5;
      const py = (e.clientY - r.top) / r.height - 0.5;
      el.style.setProperty("--ry", `${(px * 8).toFixed(2)}deg`);
      el.style.setProperty("--rx", `${(-py * 8).toFixed(2)}deg`);
    });
    el.addEventListener("pointerleave", () => {
      el.style.setProperty("--rx", "0deg");
      el.style.setProperty("--ry", "0deg");
    });
  });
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
__REVAMP_EOF__
echo "wrote src/main.js"

cat > 'README.md' <<'__REVAMP_EOF__'
# Princess Immanuel — Portfolio

A single-page portfolio built with Vite and plain HTML, CSS and JavaScript.

## Structure
- `index.html` — all page content (edit text here).
- `styles.css` — design system. Fluid sizing with `clamp()` and auto-fit grids; there are no media queries.
- `src/main.js` — animations and interactions (menu, scroll reveals, tilt, magnetic buttons, contact form).
- `public/assets/` — images served at `/assets/...`.

## Run locally
```bash
npm install
npm run dev
```
Build with `npm run build`.

## Notes
- Reduced motion is detected in `src/main.js`, which adds an `rm` class to `<html>`; the CSS needs no media query for it.
- The contact form opens an email draft. Nothing is sent or stored by the site.
- The five website demos are self-initiated studies; their carts, bookings and sign-ups are front-end only.
- Do not invent metrics, testimonials or client history. Only describe verified work.
__REVAMP_EOF__
echo "wrote README.md"

cat > 'CLAUDE.md' <<'__REVAMP_EOF__'
# Princess Immanuel portfolio

Single-page portfolio (Vite + vanilla JS). Content lives in `index.html`; styling in `styles.css`; behaviour in `src/main.js`.

## Rules
- No media queries anywhere. Use `clamp()`, `min()`, flex-wrap and auto-fit grids. Reduced motion is handled in JS via the `rm` class on `<html>`.
- Keep animations progressive: the page must work with JS disabled (the `js` class gates hidden-until-revealed states).
- Visual direction: warm cream base, ink outlines with hard shadows, coral / cobalt / butter / lilac / pink accents, Bricolage Grotesque with Instrument Serif italic accents.
- Confirmed live work: Her Digital Playbook (herdigitalplaybook.com). Five self-initiated website demos. Do not invent metrics, testimonials, credentials or client history.
- Demos are front-end only; never imply real payments, bookings or accounts.
- No secrets in source.
__REVAMP_EOF__
echo "wrote CLAUDE.md"

# keep build output and dependencies out of git
touch .gitignore
for n in node_modules dist .env; do
  grep -qxF "$n" .gitignore || echo "$n" >> .gitignore
done

# remove the old site
rm -rf concepts.css js src/content.js assets
echo "removed old files"

rm -- "$0"
echo "done"
