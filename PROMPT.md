Build **LOOP**, a complete, polished Lost & Found platform using React, Vite, Tailwind CSS and Supabase.

### Features
- Report lost/found items with title, category, location, date, description and photo.
- Browse listings with search, category and Lost/Found filters.
- Private claim requests with messaging. Never expose personal contact details.
- Listing owners can review claims and mark items as returned.
- Suggest potential matches based on item name, category and location.
- Real database persistence. No mock data or non-functional buttons.

### Design
Use a premium macOS-inspired aesthetic: clean translucent surfaces, subtle frosted glass, soft shadows, rounded corners, SF Pro-style typography, muted whites and greys with restrained orange accents. Use elegant sidebars, refined navigation, minimal icons, beautiful item cards and smooth micro-interactions. Make it feel like a polished native Mac application, not a generic dashboard. Fully responsive across desktop and mobile.

### Technical requirements
- Implement Supabase authentication, PostgreSQL database, image storage and proper Row Level Security.
- Include database SQL/schema and security policies.
- Validate inputs and enforce listing ownership and claim permissions.
- Use environment variables for Supabase configuration.
- Configure React Router correctly for GitHub Pages.
- Configure Vite's base path for the actual GitHub repository.
- Create a working GitHub Actions workflow that builds and deploys the `dist` directory to GitHub Pages.
- Ensure the deployed application works, including assets, routing and Supabase connectivity.

### IMPORTANT: Guide me through everything
I am deploying exclusively through **GitHub Pages. Vercel and Netlify are NOT allowed.**

Do not assume I have configured Supabase or GitHub.

1. First, inspect my existing project and environment. Reuse existing files where possible.
2. Build the application in manageable stages and test each stage.
3. Whenever you need something from me, such as creating a Supabase project, providing project credentials, running SQL, configuring GitHub secrets or enabling Pages, STOP and give me exact step-by-step instructions.
4. Tell me exactly where to click, what to copy, what to paste and which values are safe to share. Never ask me to expose passwords or service-role keys.
5. Generate all necessary configuration files, SQL scripts, environment templates and GitHub Actions workflows.
6. After implementation, walk me through pushing the project to GitHub and deploying it.
7. Verify the GitHub Actions build and deployment. Help debug any errors until the public GitHub Pages URL works.

Do not just give me instructions and leave me to implement things. Do the coding and configuration yourself wherever possible.

**Definition of done:** A fully functional, publicly accessible LOOP application hosted on GitHub Pages, connected to Supabase, with all core workflows working.

Start by inspecting my environment and asking only for information you genuinely need.