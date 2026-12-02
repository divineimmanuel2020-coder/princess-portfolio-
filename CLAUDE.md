# Princess Portfolio

## Purpose
A premium, editorial portfolio for an independent Website Designer & Developer. The experience is framed as an interview: visitors can explore selected live work, self-initiated concept websites, working approach, interview answers and an interactive evaluation.

## Current architecture
- Vite + vanilla JavaScript; single-page app with History API routing.
- `src/content.js` is the central editable source for profile, project and concept copy.
- `src/main.js` owns route rendering and interaction behaviour.
- `styles.css` contains the portfolio design system and responsive styles.
- Concept demos are self-initiated exercises, not commissioned client work.
- No production backend, authentication, payment processing, booking integration or email delivery is implied.

## Brand and content rules
- Working identity: Princess. Professional title: Website Designer & Developer.
- Do not invent testimonials, client results, metrics, qualifications, client history or personal contact details.
- Her Digital Playbook and Campusify are the only confirmed live selected projects.
- Campusify's broader upgrade is planned, not yet live.
- Seven concept experiences must be labelled as self-initiated concept work.
- Replace profile contact placeholders in `src/content.js` before launch.

## Routes
- / — interview-style homepage
- /about, /work, /work/her-digital-playbook, /work/campusify
- /concept-lab and /concepts/:slug
- /expertise, /approach, /interview, /evaluation, /contact

## Interaction rules
All visible controls should have real behaviour. Frontend demonstrations must be labelled as demos. Never imply a demo cart, checkout, booking or account is connected to a production service.

## Quality
- Semantic HTML, keyboard access, visible focus, reduced-motion support and responsive layouts.
- Test build and all direct routes before claiming completion.
- Keep images descriptive and avoid broken image placeholders.
- Do not commit API keys, passwords, tokens or private credentials.

## Integrations and deployment
- Vercel deployment can be configured after implementation review.
- Proposed domain is unconfirmed. Do not modify DNS.
- Resend, Supabase, Cloudinary and any other external services require explicit configuration and credentials supplied securely through environment variables.
- Keep `.env.example` free of real secrets.

## Status
- Initial app shell and content model are being established.
- Further route implementation, concept demos and QA remain outstanding.
