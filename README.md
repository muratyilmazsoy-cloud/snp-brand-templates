# snp-brand-templates

SnP / AUROCH brand templates and reusable HyperFrames compositions.
Houses the locked brand colour tokens, the VORTEX symbol, the Future
Feature mascot placeholder, and the 30-second "Business
Infrastructure" demo video in both landscape and portrait.

This is the **first stone of the brand visual system** — pre-keynote
scaffolding. Replace the placeholder mascot with the final
illustration before the 23 June 2026 launch.

License: Apache-2.0.

## What's in the repo

| Path                                             | What it is                                           |
|--------------------------------------------------|------------------------------------------------------|
| `index.html`                                     | Landscape composition (1920×1080) — main entry      |
| `portrait/index.html`                            | Portrait composition (1080×1920) — vertical entry   |
| `scenes/business-infrastructure-30sec/`          | Standalone scene HTML files + combined composition  |
| `templates/snp-brand-identity/colors/colors.css` | Locked brand colour tokens + Vortex LUT approx      |
| `templates/snp-brand-identity/brand.css`         | Stage layout + typography                            |
| `templates/snp-brand-identity/base.html`         | Reusable empty stage                                 |
| `assets/vortex.svg`                              | VORTEX symbol (M51 spiral)                           |
| `assets/future-feature-placeholder.svg`          | Mascot placeholder — replace before launch          |
| `render.sh`                                      | Render driver (HyperFrames CLI)                      |
| `renders/`                                       | Generated MP4 output                                 |
| `docs/davinci-pipeline.md`                       | Keynote finishing flow (Vortex LUT in DaVinci)      |
| `docs/brand-rules.md`                            | Locked colours, forbidden words, anchor phrases     |

## Quick start

```bash
git clone https://github.com/muratyilmazsoy-cloud/snp-brand-templates.git
cd snp-brand-templates
npm install
npx hyperframes doctor   # confirms ffmpeg + chrome are available
```

Then preview, lint, or render:

```bash
npm run dev              # live preview (HyperFrames studio)
npm run check            # lint composition
npm run render           # render BOTH landscape and portrait MP4s
```

Direct CLI usage works too:

```bash
npx hyperframes preview
npx hyperframes lint
npx hyperframes render -o renders/horizontal.mp4
```

For the portrait variant, run from the `portrait/` subfolder:

```bash
cd portrait
npx hyperframes render -o ../renders/vertical.mp4
```

## System requirements

- Node.js 18+ (tested on 24)
- FFmpeg + FFprobe (`brew install ffmpeg` on macOS)
- Chrome (HyperFrames bundles a headless-shell automatically)
- About 1 GB free disk for the puppeteer cache

`npx hyperframes doctor` will tell you what's missing.

## The 30-second demo

A four-scene category opener for "Business Infrastructure":

| Scene | Time      | Beat                                       |
|-------|-----------|--------------------------------------------|
| 1     | 0:00–0:05 | TR opening question — "Hep böyle mi kalacağım?" |
| 2     | 0:05–0:15 | Category definition — Mali altyapı + İlişkisel altyapı |
| 3     | 0:15–0:25 | Universal slogan — "Every action has a karma." |
| 4     | 0:25–0:30 | Closing answer + AUROCH wordmark           |

Rendered output:

- `renders/horizontal.mp4` — 3840×2160, 30 fps, H.264, ~7 MB
- `renders/vertical.mp4` — 2160×3840, 30 fps, H.264, ~7 MB

## Brand rules (locked)

| Token              | Value     |
|--------------------|-----------|
| `--snp-navy`       | `#030b18` |
| `--snp-cyan`       | `#4ab8ff` |
| `--snp-white`      | `#f0f4ff` |
| `--vortex-deep`    | `#061224` |
| `--vortex-glow`    | `#5ec7ff` |
| `--vortex-highlight` | `#e8f0ff` |

The three SnP colours are immutable. The three `--vortex-*` tokens
are a CSS-only approximation of the Vortex LUT used in DaVinci
Resolve — for keynote finishing, apply the real LUT in Resolve, not
in the browser. See `docs/davinci-pipeline.md`.

Brand spelling: **Standards And Partners** (with "And"). Forbidden
words and the 7 anchor phrases are listed in `docs/brand-rules.md`.

## Future Feature mascot — replacement required

`assets/future-feature-placeholder.svg` is a stand-in. The keynote
needs a final illustration:

- Vortex head + triangular SnP body
- Wordmark on body, navy fill, cyan halo
- Delivered as layered SVG + transparent PNG

When the final asset is ready, drop it in at the same filename and
re-run `./render.sh`. Every scene picks it up automatically.

Target swap date: before 9 June 2026 (14 days before launch).

## Keynote pipeline — what this repo doesn't do

This repo produces SDR H.264 MP4s suitable for social, preview reels,
and internal review. The keynote stage delivery flows through
DaVinci Resolve 19+ for:

- Vortex LUT colour grading
- ProRes 422 HQ master at UHD
- Audio finishing (VO + room mics)
- Burned-in or sidecar captions

Full pipeline in `docs/davinci-pipeline.md`.

## Next steps before launch

1. Replace placeholder mascot with final illustration
2. Run the Vortex LUT in DaVinci on the existing MP4s
3. Record the keynote voiceover and lay it under the timeline
4. Build the other 5 keynote scenes (manifest reprise, 6 ad films)
5. Lock the captioning track (TR + EN)

## Authority

- Brand colours, slogan, mascot definition: `~/.claude/CLAUDE.md` §6
- Brand rules mirrored in: `docs/brand-rules.md`
- Composition rules: `npx hyperframes docs` and the HyperFrames
  AGENTS / CLAUDE files in this repo (`HYPERFRAMES_AGENTS.md`,
  `HYPERFRAMES_PROMPTS.md`)
