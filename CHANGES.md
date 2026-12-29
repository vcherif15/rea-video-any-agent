# Changes in this edition

This repository is a modified version of
[JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), distributed
under the Apache License 2.0. Original copyright and attribution are in
`LICENSE` and `NOTICE`. Files were changed as follows:

- Removed named-agent branding, plugin folders and install instructions.
  The skill installs into any agent: `scripts/install_skill.sh` links it
  into agent skill folders (`SKILLS_DIR` overrides, default
  `~/.agents/skills`), and agents without a skill system can read
  `skills/rea-video/SKILL.md` directly.
- Renamed the optional named-agent reader modules to generic
  `rea_video/agent_reader.py` and `rea_video/external_reader.py`, with
  matching generic environment variables (`REA_AGENT_*`, `REA_EXTERNAL_*`).
- Added binding remake rules in
  `skills/rea-video/references/assets-and-transitions.md`, referenced from
  `SKILL.md` and `references/code-render.md`: generate or source picture
  assets for hero objects, textures and background plates before
  animating, SVG only for icons and simple geometry; rebuild every
  transition with the measured kind, frame timing, duration and easing
  curve, verified against reference frames.
- Rewrote `README.md` and `AGENTS.md` for the any-agent edition.
- Everything else from the original is included: engine, skill, docs,
  example case reports, translated READMEs, eval results and brand artwork.
  The 71 MB of example case media binaries ship as the `examples-media`
  release asset, fetched by `scripts/fetch_examples.sh`, because git
  snapshots here carry text. Only the named-agent plugin folders and a
  community QR image were left out.
