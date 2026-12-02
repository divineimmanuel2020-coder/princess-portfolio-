# Princess Portfolio

## Purpose and architecture
Premium, editorial, interview-style portfolio for an independent Website Designer & Developer.
- Vite + vanilla JavaScript SPA; routes are handled in `src/main.js`.
- `src/content.js` is the editable profile, project, concept, interview and process content.
- `styles.css` contains the portfolio and per-concept design systems.
- `assets/README.md` explains final media replacement.

## Confirmed live work
- Her Digital Playbook — educational resource platform.
- Campusify — student-centred affordable marketplace. A broader upgrade is planned, not yet live.
Do not invent performance metrics, testimonials, credentials, client history or integrations.

## Concept lab
All seven concept websites are self-initiated demonstrations, not commissioned client projects:
1. AURA SKIN — skincare commerce.
2. THE OLIVE TABLE — restaurant, reservation-request and menu-order demonstration.
3. MAISON ÉLARA — fragrance boutique.
4. ATELIER NOIR — fashion collection.
5. VELVET BEAUTY — cosmetics and colour.
6. ESTATE & CO. — property search and enquiry demonstration.
7. FLOWSPACE — SaaS marketing and sample dashboard.
Each concept has brand-specific styling and copy. Cart, wishlist, menu ordering, reservation, property enquiries and dashboard controls are front-end demonstrations only; no production service is connected.

## Quality and interaction rules
- Maintain responsive layouts, semantic controls, visible keyboard focus and reduced-motion support.
- Keep all demo limitations clear. Never imply real payment, booking, authentication, persistence or server-side email.
- No secrets or real credentials in source.
- GitHub Actions runs `npm install` and `npm run build` on pushes and pull requests to `main`.
- `vercel.json` rewrites nested paths to the SPA entry point.
- Before launch, complete browser-based route and interaction testing, mobile/desktop visual QA, accessibility review, final copy review and replacement of placeholder profile details/media.

## Personalisation and launch checklist
- Confirm public-facing name/brand treatment.
- Add approved portrait, intro video with captions/transcript, and final project imagery.
- Configure a real contact email and social URLs in `src/content.js`.
- Verify live project details and technologies before publishing claims.
- Confirm Vercel project settings and domain separately; do not change DNS without approval.
- Add external services only after scope, credentials and privacy requirements are agreed.
