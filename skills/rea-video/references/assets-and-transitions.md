# Assets first, transitions measured

This edition adds two binding rules to every remake, especially code-rendered
motion graphics. They exist because a remake can match the reference layout
and still look cheap: flat SVG heroes, and generic fades where the reference
had a designed transition.

## 1. Generate assets, do not draw SVG heroes

Before animating anything, list every visual object the reference uses and
classify it:

| Object kind | Required source |
|---|---|
| Hero object, character, product, device, food, vehicle, creature | Generated or sourced picture asset: transparent cutout, photo, or 3D-style render with real shading and depth |
| Texture, background plate, environment, material | Generated or sourced image, keyed or graded to the scene |
| Icon, glyph, simple geometric mark, chart line, mask shape | SVG or native shape is allowed |
| Type | Real font, matched to the reference |

Rules:

- An SVG, emoji, CSS shape or flat vector illustration must never stand in
  for a hero object. If the reference hero has volume, light, texture or
  detail, the remake hero is a picture asset with volume, light, texture
  and detail.
- Prepare assets before animation, not after. Each asset gets a job in the
  shot, a transparent background when it moves over other layers, clean
  edges, and enough resolution for its largest on-screen size.
- Generate assets when no suitable licensed source exists. Write the
  generation prompt from the breakdown: subject, angle, lighting direction,
  palette, material, background removed. Keep one consistent style and
  light direction across the asset set.
- Record every asset in `assets/SOURCES.md`: file, source or generation
  prompt, licence, and which shot uses it.
- Depth is part of the asset: shadow, occlusion, parallax layers and
  foreground/background separation come from the asset set, not from
  decorative lines drawn around a flat shape.

Gate, before delivery: list the hero objects per shot and their asset files.
Any hero that is an SVG or flat shape fails the remake. Fix the asset, do
not explain the failure away.

## 2. Copy transitions from the engine measurement

The breakdown measures transitions: type, start frame, duration, direction,
and the motion of the elements involved (`video/rhythm.md`, the transitions
data in `breakdown.json`). A remake must use those measurements, not a
house style.

For every cut in the remake:

1. Read the measured transition: kind (cut, whip, zoom through, morph,
   element carry-over, mask reveal, camera move, fade, other), start time
   and duration in frames at the project frame rate.
2. Rebuild that kind with the same duration and the same timing: when the
   outgoing element leaves, when the incoming element lands, and any hold
   or overlap between them.
3. Match the easing, not just the endpoints. Sample the reference element
   positions across the transition frames and fit the curve: ease-out,
   ease-in-out, overshoot, spring, linear, stepped. Use the fitted curve
   in the remake engine, with the same overshoot amount and settle time.
4. Carry the shared element when the reference does: if one object, colour
   or shape persists through the cut while the world changes around it,
   the remake keeps that same element continuous. Never cover the frame
   to hide a cut the reference made in the open, and never slice a scene
   in when the reference transformed into it.
5. Vary nothing by default. If the reference repeats one transition family
   with different parameters per cut, copy the parameter changes too. If
   it uses a different transition every cut, so does the remake.

Gate, before delivery: extract frames at each transition midpoint from the
reference and the remake and compare them side by side. Kind, duration,
direction and easing must read the same. A generic fade or slide standing
in for a measured transition fails the remake.

## Order of work

1. Breakdown with this tool.
2. Asset list and asset generation, before any animation code.
3. Transition table from the measurement: cut, kind, frames, easing.
4. Build the remake using the assets and the transition table.
5. Run both gates, fix, then deliver with the asset sources.
