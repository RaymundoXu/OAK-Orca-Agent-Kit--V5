# Interaction and motion

Identify the change users need to understand. Add motion where it clarifies spatial direction, continuity or feedback. These ranges are starting points in milliseconds.

| Event | Duration |
|---|---|
| Press | 80–120 |
| Hover, focus | 120–180 |
| Toggle, selection | 150–220 |
| Dropdown | 150–220 |
| Expand, collapse | 180–280 |
| Dialog | 200–300 |
| Bottom sheet | 250–350 |
| Page transition | 250–350 |

Decelerate on entry, keep exits short and maintain continuity. Track gestures directly and settle after release. Reverse from the current position when interrupted. Avoid queuing animations. Provide immediate feedback without blocking input, fabricating success or delaying real results. Honor prefers-reduced-motion and system preferences. Reduce movement and preserve clear static feedback.

## Conversation editing exercise · synthetic only

1. Open a conversation and save list position. Focus the editor. Check the soft keyboard leaves text and the main action accessible and that long content scrolls.
2. Trigger confirmation under approved project conditions. Contain focus in the modal. On cancel restore cursor, selection and draft. Support keyboard and button dismissal.
3. Repeated taps produce a single simulated submission. Exercise success, confirmed failure and unknown outcome separately. Avoid forcing a user reading older messages to the bottom. Preserve position and selection on return.
4. Test rapid back navigation, interruption, enlarged text and reduced motion. Inspect playback, recording or a time sequence. Mark untested hardware behavior explicitly. Desktop simulation cannot establish real keyboard, haptic or native gesture behavior.
