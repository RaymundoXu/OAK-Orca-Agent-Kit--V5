# Design system · extract decisions from working screens

Keep project decisions in the existing DESIGN.md. Tie each choice to a rendered example and the problem it solves. Reuse existing rules before filling gaps.

| Area | Record and verify |
|---|---|
| Foundations | Semantic colors, type and weights, size and line height, multilingual text, number alignment, spacing, icon strokes, radii and shadows. Measure body, muted text and focus contrast |
| Layout | Primary task, hierarchy, grid, breakpoints, margins and safe areas. Try long names, amounts, narrow screens, enlarged text and empty lists |
| Components | Structure, sizes, variants, reuse, disabled reasons and overflow. Share implementations for similar uses |
| Interaction | Inputs, focus order, alternatives to gestures, confirmation conditions, recovery and return behavior |
| Motion | Purpose, trigger, start and end states, duration, interruption and reduced motion |
| Content | Titles, action verbs, units, dates, errors and next steps. Make simulated outcomes unmistakable |

## Example · send control

| State | Visible cue | Behavior |
|---|---|---|
| Default, hover, focus, pressed | Primary action, visible focus, press feedback | Support keyboard and touch without depending on hover |
| Disabled | Nearby reason | Block submission and show how to recover |
| Sending | Progress with stable dimensions | Prevent duplicate submissions |
| Success | Message appears in the thread | Clear only the corresponding draft after confirmed success |
| Confirmed failure | Original text and recovery action | Preserve edits and allow safe retry |
| Unknown outcome | Pending verification | Verify before any resend |

Show applicable states only. Compare narrow and wide layouts using the same synthetic fixtures. Complex projects may use an internal component page or existing Storybook. Keep debug controls out of the released UI.
