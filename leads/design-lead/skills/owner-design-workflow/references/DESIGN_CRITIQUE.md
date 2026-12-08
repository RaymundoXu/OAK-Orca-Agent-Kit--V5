# Design critique and refinement

Keep evidence in the existing prototype record or PR. Fix the version, device, scenario and synthetic data. Share only authorized, sanitized material.

1. **Visual review.** Compare baseline, candidate and real references at equal dimensions. Identify what draws attention first, where the primary action sits and which separators or cards can go. Inspect typography, icon alignment, long content, contrast and responsiveness.
2. **Interaction review.** Operate the journey from entry to result, then try cancellation, back, repeated input, failure and recovery. Check keyboard, touch, focus, scrolling, transitions and reduced motion on target devices. Use Playwright where helpful. Record device, actual steps and results. Screenshots prove static appearances only.
3. **Independent review.** For important features follow crew/ROUTING.md. A visually capable reviewer who did not implement the work inspects the fixed prototype, real references and key states directly. Operate it where possible or inspect recordings and report limits. If unavailable, report independent review as unverified, continue self-checks and preserve existing required acceptance.

Record each finding as “scenario → observed problem → user impact → smallest fix → same-scenario retest”. Fix task disruption, misleading states and accessibility defects before visual polish. Example: cancelling on a narrow screen resets the cursor, forcing users to relocate their edit. Restore the selection and verify cancellation with long text. Compare the approved prototype and integration candidate with the same data and viewport.

## Diagnostic scorecard

| Dimension | Points | Evidence |
|---|---|---|
| Visual quality | 20 | Type, iconography, details, brand |
| Composition | 15 | Proportion, space, alignment |
| Hierarchy | 10 | Priority and scanning |
| Interaction | 15 | Journey, editing and restoration |
| Motion and feedback | 10 | Continuity, timeliness, interruption |
| Usability | 10 | Effort and correction |
| Consistency | 10 | Shared components and meaning |
| Accessibility and adaptation | 10 | Contrast, keyboard, touch and screens |

Cite observations per dimension. Mark untested areas unverified and omit the total if incomplete. At 90–100 consider preview, 80–89 target specific fixes, 70–79 revisit layout and interaction, below 70 revisit direction. Scores guide judgment and cannot grant acceptance, trigger approvals or override confirmed choices. Explicitly report and fix blocked core tasks, severe accessibility barriers and misleading money states regardless of score.
