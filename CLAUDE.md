# Princess Portfolio

## Purpose and architecture
A colourful, expressive personal portfolio for an independent Website Designer & Developer. The portfolio comes first; interview-style discovery is the supporting experience.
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
- Visual direction: bright warm-cream base with cobalt, coral, lilac and butter-yellow accents; bold friendly typography; editorial collage imagery; rounded but refined controls; lively text entrances and scroll reveals.
- Navigation must use plain language: About me, My work, Website demos, What I do, FAQs, and Let's talk. Never expose internal labels such as Concept Lab, Expertise, Approach, Interview Room or Evaluation in primary navigation.
- Keep the website unmistakably a personal portfolio, not an agency template. Lead with real work and substantial interactive demonstrations; use the interview/FAQ content to answer client questions naturally.
- Concept websites should feel like complete, independently art-directed sites with meaningful content sections and working front-end interactions, not sparse previews.
- Keep all demo limitations clear. Never imply real payment, booking, authentication, persistence or server-side email.
- No secrets or real credentials in source.
- GitHub Actions runs `npm install` and `npm run build` on pushes and pull requests to `main`.
- `vercel.json` rewrites nested paths to the SPA entry point.
- Before launch, complete browser-based route and interaction testing, mobile/desktop visual QA, accessibility review, final copy review and replacement of placeholder profile details/media.

## Current redesign direction
- Homepage has been rebuilt around a direct promise, colourful project collage, real project previews, website demos and plain-language service summary.
- Primary navigation simplified; the former Interview page is now a clean FAQ page without visitor-facing draft-edit controls.
- A colourful visual system and motion/reveal effects have been added. Verify contrast, mobile overflow, keyboard navigation and reduced-motion behaviour after deployment.
- Vercel reported a deployment rate limit on 2026-12-02 and asked for a 24-hour retry window. Do not claim the latest redesign is live until a fresh deployment is verified.

## Personalisation and launch checklist
- Confirm public-facing name/brand treatment.
- Add approved portrait, intro video with captions/transcript, and final project imagery.
- Configure a real contact email and social URLs in `src/content.js`.
- Verify live project details and technologies before publishing claims.
- Confirm Vercel project settings and domain separately; do not change DNS without approval.
- Add external services only after scope, credentials and privacy requirements are agreed.
