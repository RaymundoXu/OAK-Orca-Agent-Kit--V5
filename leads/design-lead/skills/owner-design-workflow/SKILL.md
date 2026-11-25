---
name: owner-design-workflow
description: "The Owner's end-to-end UI/UX design workflow. Read this skill before building or redesigning any website, app, admin panel, dashboard or component interface. It sets the order — gather references, lock the style in DESIGN.md, build pages, then screenshot self-review and wait for feedback — and says which skill to use at each step. Not for backend-only, API or no-UI refactors, or for small changes whose fix is already clear, such as copy or spacing tweaks."
---

# The Owner's UI/UX Design Workflow

Assume the Owner is not a professional designer and will not edit designs in a design tool. The Owner picks a good-looking reference as a starting point, then looks at a live preview in the browser and gives feedback, iterating round by round. Do not "freestyle" from scratch.

## Aesthetic principles

**Default hard rule: showing is not reading.** Users understand at a glance; information is layered, secondary details are tucked away, and screens are not stacked with text and numbers. The Owner may rewrite this rule under "Owner preferences" below.

**Avoid:** AI-looking default templates — identical left/right split layouts, gradient purple buttons, emoji everywhere, "SECTION 01" style labels — and walls of tables crammed with information.

Once a style is written into DESIGN.md, every page follows it; do not switch styles page by page.

## Owner preferences (filled in by the Owner after installation; may be left blank)

- Layouts or interactions liked before: <e.g. card layouts, click-to-expand, frosted glass>
- Dislikes: <…>
- Favourite reference apps or sites: <…>

These are references, not limits. If another interaction or texture suits the product better, propose it boldly and let the Owner decide after seeing it.

## Workflow

### Step 0: Read the current state
- If the project root has a `DESIGN.md`, read it and go straight to step 3.
- If not, start at step 1. If the project already has an interface, screenshot it first.

### Step 1: Gather references
**Sources**, in priority order:
1. Reference screenshots sent by the Owner — highest priority.
2. A design reference library, such as Mobbin's official MCP (`https://api.mobbin.com/mcp`, signed in with OAuth, no API key). Setup: https://docs.mobbin.com/mcp/clients/overview.
3. If no reference library is connected in this environment, remind the Owner to connect one or ask for screenshots. Never pretend to have consulted one.

**When using a reference library like Mobbin:**
- Search single screens, complete multi-step flows and website sections separately. For apps, prefer complete flows to see how pages connect.
- Describe one kind of screen per search and name the app type; avoid vague style words like "modern" or "clean". To see a specific app, name it directly.
- 5–10 results per search is enough.
- Always look at the returned images themselves, not just the metadata.
- Pick the 3–5 most useful and write one or two sentences each on what to borrow (layout, interaction, information hierarchy), with links.
- Save references worth keeping into a collection named after the project for next time.
- If results include a usage notice, show it to the Owner verbatim.

### Step 2: Set the style and create DESIGN.md
- Pick 2–3 style directions that best fit the product (for example, the design languages of products such as Linear, Apple or Raycast). At least one should go beyond the Owner's known preferences, to show a direction the Owner would not think of.
- Put the 2–3 directions side by side on one comparison page for the Owner to choose. **Do not start real pages before the Owner chooses.**
- After the choice, write DESIGN.md in the project root with an "Owner preferences" section, and fix colours, typography, spacing, radii, shadows or frosted glass, and component states.

### Step 3: Build pages
- Use shadcn for base components: run `npx shadcn@latest init` if the project lacks it. Take all styles from DESIGN.md tokens; never hard-code colours.
- If design skills are available (style comparison, page polishing, highlight interactions, motion, accessibility checks), use them as their own instructions say. No heavy motion in admin and tool interfaces.
- **Previews must be clickable end to end**: deliver a running, interactive prototype, not a static mockup.
  - Main flows work from start to finish; pages navigate for real; no dead buttons or broken links.
  - Every clickable element gives feedback: pressed, hover, loading, success or failure states, and page transitions.
  - Without a backend, fill pages with realistic fake data and say which data is fake at handoff.
  - App projects default to a phone-sized preview. For Expo (React Native) projects, also provide an Expo Go QR code so the Owner can try it on their own phone. Note any features that need a real device (push, camera, haptics).

### Step 4: Screenshot self-review
- Start a local preview and take one screenshot at desktop width and one at phone width; review them yourself first.
- Click through the main flows yourself to confirm there are no dead buttons, wrong pages or missing states.
- Check against DESIGN.md and the principles above; fix anything that looks AI-generated or inconsistent.
- If an accessibility tool is available, check contrast and responsiveness.

### Step 5: Hand to the Owner and wait for feedback
- Give the Owner a preview link or screenshots plus three to five sentences on what changed and why. No long design write-ups.
- Change only what the Owner points out in each round. When the Owner says "settled", add the newly agreed rules to DESIGN.md and reuse them on the next page.

If a skill or reference library is not available in the current environment, skip that part and say so at handoff; do not invent a substitute.
