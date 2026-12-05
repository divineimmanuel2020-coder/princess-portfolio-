# Princess Immanuel portfolio

Single-page portfolio (Vite + vanilla JS). Content lives in `index.html`; styling in `styles.css`; behaviour in `src/main.js`.

## Rules
- No media queries anywhere. Use `clamp()`, `min()`, flex-wrap and auto-fit grids. Reduced motion is handled in JS via the `rm` class on `<html>`.
- Keep animations progressive: the page must work with JS disabled (the `js` class gates hidden-until-revealed states).
- Visual direction: porcelain base (#f6f3ee) with ink (#100d16) type and dark ink feature panels; one violet → pink → amber gradient used for italic accents, numbers and hover states; Instrument Serif for display, Geist for text, Geist Mono for small labels. Quiet, editorial, lots of space. No neo-brutalist hard shadows or thick outlines.
- Confirmed live work: Her Digital Playbook (herdigitalplaybook.com). Five self-initiated website demos. Do not invent metrics, testimonials, credentials or client history.
- Demos are front-end only; never imply real payments, bookings or accounts.
- No secrets in source.
