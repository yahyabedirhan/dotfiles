# Remotion usage

Start a project with `npx create-video@latest --yes --blank`.

## Checks

- **Stills at key frames.** Agents render stills with `npx remotion still <Id> out/<video>/<name>.png --frame=<n>`, and look at them before they call a change done.
- **Timing.** `npx remotion compositions` shows each composition's fps, size and length.
- **Agent skills.** Keep the Remotion skills in the project, not global.
  Agents read `remotion-best-practices` before they write Remotion code; it routes to the other Remotion skills.

## Pitfalls

- `create-video --yes` skips the "add agent skills?" question.
  Add them afterwards with `npx skills add remotion-dev/skills`.
- The skills want scene lengths written inline as numbers, so Studio can drag them.
  A project that computes lengths, such as from narration, gives that up.
- Round before `Math.ceil`.
  `6.3 s × 30 fps` is `189.0000001` in floating point, so a plain `ceil` gives one extra frame per scene.
  Round to three decimals first.
- CSS transitions and Tailwind animation classes don't render.
  Every motion goes through `interpolate()` on the current frame.
- Remotion's voiceover guide assumes ElevenLabs and an API key.
  [Kokoro](../kokoro/index.md) replaces it locally.
- Audio uses `<Audio>` from `@remotion/media`, not the older one in `remotion`.
- The first render downloads Chrome Headless Shell into `node_modules/.remotion`.
