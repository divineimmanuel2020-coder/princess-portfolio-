# Princess Portfolio

A considered, interview-style portfolio for an independent Website Designer & Developer.

## Run locally
```bash
npm install
npm run dev
```

Build for production with `npm run build`; preview with `npm run preview`.

## Current structure
- `src/content.js` — editable profile, project, concept and interview content.
- `src/main.js` — page routing and front-end interactions.
- `styles.css` — responsive editorial design system.
- `CLAUDE.md` — project vision, conventions and status.
- `assets/README.md` — instructions for replacing personal media and imagery.

## Portfolio routes
Home, About, Selected Work, both live case studies, Concept Lab, seven concept demos, Expertise, Approach, Interview, Evaluation and Contact.

## Important content to complete
Update the profile email and social links in `src/content.js`, add an approved portrait and introduction video, and verify project descriptions and imagery before launch.

## Demo limitations
The concept store cart, restaurant reservation form, property search and SaaS dashboard are front-end demonstrations. They do not process real payments, make real bookings, provide production authentication or save data to a backend. The contact form prepares an email draft locally; it does not send messages through a server.

## Automated build check

GitHub Actions runs `npm install` and `npm run build` on pushes and pull requests to `main`. The first production-build workflow completed successfully. This confirms the Vite bundle compiles; it does not replace browser-based route, accessibility or interaction testing.

`vercel.json` rewrites portfolio paths to the Vite app entry so direct visits to nested routes can load the client-side router.

## Deploy
This project uses Vite. Vercel can build it with:
- Build command: `npm run build`
- Output directory: `dist`
- Install command: `npm install`

Do not configure production domains, DNS or third-party credentials until explicitly approved.
