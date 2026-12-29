# rea-video, any-agent edition

Reverse-engineer any video. Shot by shot: was it filmed, AI-generated or
coded, and how to remake it.

This is a modified edition of
[JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), kept as close
to the original as possible, with three changes:

1. **No named-agent branding.** Nothing here assumes a specific agent.
   Install it into any agent that can run commands and read a skill folder.
2. **Assets first.** A remake must generate or source real picture assets
   for hero objects, textures and background plates before animating.
   SVG is only for icons, glyphs and simple geometry, never as the hero.
3. **Measured transitions.** A remake copies each transition from the
   breakdown measurement: kind, start frame, duration, direction, overlap
   and easing curve, verified against reference frames at the midpoint.
   Generic fades standing in for designed transitions fail the remake.

Every breakdown is written in VIDEO.md, an open format agents read layer by
layer, plus a human report (`report.html` / PDF).

## Install into any agent

Requirements: ffmpeg and Python 3.10 or newer.

```bash
git clone https://github.com/vcherif15/rea-video-any-agent
cd rea-video-any-agent
bash scripts/install_skill.sh
rea-video --help
```

The installer sets up the CLI and links `skills/rea-video/` into the agent
skill folders it finds (`~/.agents/skills` by default). Point it anywhere
else with `SKILLS_DIR`:

```bash
SKILLS_DIR=/path/to/your/agent/skills bash scripts/install_skill.sh
```

No skill system in your agent? It still works: tell the agent to read
`skills/rea-video/SKILL.md` in this repo and follow it. That file is the
whole workflow.

Everything the agent needs is in this repo: the engine, the skill and its
references, the docs, the example case reports under `docs/cases/`, the
translated READMEs and the eval results. The example media itself (case
videos and shot frames, 71 MB of binaries) ships as a release asset:

```bash
bash scripts/fetch_examples.sh
```

Then, in your agent:

```text
Break down this video: /path/to/video.mp4
```

Or run the CLI yourself:

```bash
rea-video survey ref.mp4 -o out/ref
rea-video decompose ref.mp4 -o out/ref --lang en
rea-video summary out/ref/breakdown.json
```

## What it can break down

Live footage, AI video, avatars, 3D and 2D animation, code and template
renders, screen recordings and mixed edits. Each shot is judged separately,
then reassembled on the original timeline, with captions and styled text,
stickers and overlays, editing rhythm and transitions, voice, music and
sound effects, and the real material you would need to supply to remake it.

A video-capable model can be hooked up for more accurate calls and a
reverse-engineered prompt per shot. It works without one: an agent that can
see images checks the uncertain shots itself.

## Remaking

The report's second part is a remake plan for the model or route you choose.
In this edition the remake rules in
`skills/rea-video/references/assets-and-transitions.md` are binding:
assets generated before animation, no SVG heroes, and transitions rebuilt
with the measured timing and easing, checked frame by frame.

## Licence and attribution

Apache License 2.0, see `LICENSE`. Original work copyright 2026 JuneYaooo,
see `NOTICE`. Changes in this edition are listed in `CHANGES.md`.
