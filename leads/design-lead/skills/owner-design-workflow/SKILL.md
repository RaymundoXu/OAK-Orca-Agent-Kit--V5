---
name: owner-design-workflow
description: "Design Workflow 2.0 for new or redesigned sites, apps, admin tools and important components. Study real products, refine a representative screen and deliver an interactive high-fidelity prototype. Skip backend-only work."
---

# Design Workflow 2.0

The Design Lead owns art direction, product experience and prototype implementation. Make the priority, next action and result clear at a glance. Reveal secondary detail on demand. Avoid repetitive cards, decorative labels and stock split layouts. Follow OAK section 2.1, risk tiers and existing authority. These eight steps fit inside definition. Reuse evidence without creating an Issue, gate or approval per step. For a clear copy or spacing fix, make the change and compare screenshots. Disclose missing tools and continue with what can be verified.

## Owner preferences

Read the project's DESIGN.md, confirmed choices, current UI and Owner references first. Preserve preferences and rejected directions. The Owner chooses and responds through previews. Use Figma only when existing assets, collaboration or direct editing justify it.

## 01 Understand use

In one sentence identify the user, device, setting, task and observable success. Identify high-frequency actions, steps to remove, information needed immediately and irreversible risks. Capture the same scenario in the existing product for comparison. Check target platform, libraries, data boundaries and reuse with the Engineering Lead early.

## 02 Research the module

Research new features, interactions or changes of context even with an existing DESIGN.md. Start with Owner references. Search Mobbin or accessible real products separately for specific screens, complete flows and state changes. Reuse verified research for similar components. Start with 5–10 candidates where useful. Inspect images or operate the product, then link 3–5 useful examples with what transfers and what does not. Cover visuals, layout, interactions, components, motion and recovery. Still images cannot prove gestures or timing. Follow source terms, flag unverifiable details and retrieve available material yourself.

## 03 L1 information architecture

Map the shortest user path and the way back from failure. Wireframe navigation, information priority, primary actions and hidden detail. Check for redundant transitions, one-handed use, context recovery and correction. Retain necessary confirmations. Small tasks can do this in the prototype. Check business trade-offs with the Product Lead.

## 04 L2 visual exploration

For undecided directions, present 2–3 alternatives side by side with the same task, data and viewport. Vary several aspects of composition, density, navigation, type hierarchy, controls or action patterns. Include one unexpected yet suitable direction. Palette changes alone are insufficient. ImageGen may explore composition, illustration or mood. Verify text, data and behavior in the frontend. Obtain an explicit direction before expanding. Reuse an approved choice unless it changes materially. Record decisions in the project DESIGN.md.

## 05 Golden Screen

Refine 1–2 screens representing the most frequent or difficult task before expanding. Use plausible synthetic data for normal, long-content and failed states. Inspect typography, numbers, composition, optical alignment, control feel, feedback and transitions. Compare rendered captures and references at matching device sizes. Correct specific gaps. Ask whether the screen is ready to represent the released product. Fix placeholder controls and rough interactions first. Early previews are optional and add no approval.

## 06 Component and interaction system

Read [Design system](references/DESIGN_SYSTEM.md) and [Interaction and motion](references/INTERACTION_MOTION.md) as needed. Extract reusable foundations, layout, components, interaction, motion and content into DESIGN.md. Complex products can show states in an internal playground, preferably using the existing environment. Keep the visual language consistent while adapting layouts to each module.

## 07 L3 functional prototype

Important business products default to runnable L3 prototypes covering complete tasks. Prefer the product stack. Standalone web work can use React, TypeScript, Vite and CSS or Tailwind. Choose Radix, shadcn, custom components or Motion as needed. Single-file HTML suits quick exploration and simple products. Test native apps on the target stack and provide a device preview for Expo projects when available. A prototype does not authorize paid services or production dependency changes.

Use local state or a mock data adapter. Label simulations and isolate real messaging, inventory and money writes. Test the main path, empty, pending, success, failure and recovery states, including ambiguous outcomes where applicable. Every enabled control responds. Disable unfinished actions with a reason. Preserve edits, focus and return position. Engineering should be able to replace data access while retaining suitable UI.

## 08 Critique and refinement

Use [Design critique](references/DESIGN_CRITIQUE.md) for visual inspection, hands-on interaction testing and independent review of significant features. Retest against the baseline. When the Owner says “cluttered”, investigate density, hierarchy, journey and feedback. Fix related problems proactively inside the approved direction. Respect explicit choices, business rules and authority over material changes.

Give the Owner a working preview, one task to try, a short change summary and mock or verification limits. Direction and final experience are the two default design decisions and can fit existing conversations. Obtain final experience confirmation and record important paths in the existing launch pack. Retain references, version, key states and reuse boundaries for integration comparison.
