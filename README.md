# Princess Immanuel — Portfolio

A single-page portfolio built with Vite and plain HTML, CSS and JavaScript.

## Structure
- `index.html` — all page content (edit text here).
- `styles.css` — design system. Fluid sizing with `clamp()` and auto-fit grids; there are no media queries.
- `src/main.js` — animations and interactions (menu, scroll reveals, magnetic buttons, demo carousel, contact form).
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
