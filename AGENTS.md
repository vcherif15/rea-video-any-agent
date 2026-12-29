# rea-video, any-agent edition: instructions for agents

- First use: run `bash scripts/install_skill.sh` (installs the CLI and links
  the skill into agent skill folders; `SKILLS_DIR` overrides the target,
  default `~/.agents/skills`; needs ffmpeg and Python 3.10+), then confirm
  with `rea-video --help`. Any agent that can run commands can use this;
  if your agent has no skill system, read `skills/rea-video/SKILL.md`
  directly and follow it.
- When the user asks to break down a video, judge how it was made, mark
  real material, split music and sound effects, or remake it, read
  `skills/rea-video/SKILL.md` first and follow its workflow, including
  reviewing low-confidence shots yourself.
- Remakes follow `skills/rea-video/references/assets-and-transitions.md`:
  generate or source picture assets for hero objects before animating
  (SVG only for icons and simple geometry), and rebuild every transition
  with the measured kind, frame timing, duration and easing curve.
- Repository layout:
  - `skills/rea-video/`: the agent skill (workflow plus references)
  - `rea_video/`: the CLI and breakdown engine; model capability maps in
    `rea_video/capabilities/`
  - `docs/`: human documentation
- Never commit secrets. VLM configuration is read through `--env-file`.
- This is a modified edition of JuneYaooo/rea-video under Apache 2.0.
  Keep `LICENSE` and `NOTICE` intact; changes are listed in `CHANGES.md`.
