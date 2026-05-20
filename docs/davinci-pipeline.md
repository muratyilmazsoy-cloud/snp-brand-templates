# DaVinci Resolve pipeline — keynote finishing

This repo ships an HTML→MP4 render path good enough for social posts,
preview reels, and internal review. **Anything destined for the
23 June 2026 keynote stage goes through DaVinci Resolve** for color,
grade, and audio finishing using the "Vortex LUT".

## What this repo produces

`render.sh` (or `npm run render:horizontal` + the `portrait/` project)
emits two MP4 files via HyperFrames:

| File                       | Resolution  | Notes                              |
|---------------------------|-------------|------------------------------------|
| `renders/horizontal.mp4`  | 3840×2160   | 4K landscape, 30 fps, H.264        |
| `renders/vertical.mp4`    | 2160×3840   | 4K portrait, 30 fps, H.264         |

These are SDR. They use a CSS-only approximation of the Vortex LUT
(see `templates/snp-brand-identity/colors/colors.css` → `--vortex-*`).

## Keynote finishing flow

1. **Import**: drop the HyperFrames MP4 into a DaVinci Resolve 19+
   project at the destination delivery resolution.
2. **Apply Vortex LUT**: load the team's `Vortex.cube` LUT in the
   Color page (Project Settings → Color Management → Open LUT Folder
   to install it). Apply to the master timeline node.
3. **Audio**: import the keynote voiceover + room mic stems on
   tracks A1/A2. Sync to the visual beat marks below.
4. **Captions**: keep the Türkçe + English bookend captions on a
   subtitle track so the deck can be exported with subtitles burned
   in or as a sidecar `.srt`.
5. **Deliver**:
   - Stage screen: ProRes 422 HQ, UHD, 30 fps
   - Web hero: H.264, 1080p, 12 Mbps
   - Vertical social: H.264, 1080×1920, 8 Mbps

## Beat markers (for VO timing)

| Time   | Beat                                  | Visual cue                    |
|--------|---------------------------------------|-------------------------------|
| 0:00.2 | Scene 1 fade in                       | "Hep böyle mi kalacağım?"     |
| 0:01.4 | Sub-line appears                      | Cyan italic                   |
| 0:05.0 | Scene 2 enter                         | Category card lands           |
| 0:07.0 | Left leg (Mali) lands                 | Decorative grid               |
| 0:07.8 | Right leg (İlişkisel) lands           |                              |
| 0:15.0 | Scene 3 enter — VORTEX in             | Spiral fade-in over 1.4 s    |
| 0:16.2 | Slogan reveal                         | "Every action has a karma."  |
| 0:25.0 | Scene 4 enter                         | "Artık yalnız değilsin."     |
| 0:26.3 | Mascot reveal (placeholder)           | Replace before launch        |
| 0:27.1 | AUROCH wordmark                       |                              |

## Vortex LUT — CSS vs DaVinci

The CSS approximation in this repo (`--vortex-deep`, `--vortex-glow`,
`--vortex-highlight`) is purely a preview aid. The actual Vortex LUT
shifts:

- Blue mid-tones toward cyan (≈ +6 hue rotation)
- Deepens shadows in the navy band (lift down ~0.04)
- Pulls highlights toward `#e8f0ff` cool-white

Final grade is non-destructive in Resolve. Do not bake the LUT into
HyperFrames output — keep the source flat and let the colourist drive
the look in finishing.

## Replacing the Future Feature mascot

The mascot in `assets/future-feature-placeholder.svg` is a stand-in.
For the keynote, an illustrated mascot (vortex head + triangular SnP
body, see SnP brand book §6) replaces the placeholder. Pipeline:

1. Receive final mascot as a layered Illustrator / SVG file.
2. Export a transparent PNG at 1024×1280 + an SVG copy.
3. Replace `assets/future-feature-placeholder.svg` (keep the filename
   so all scenes pick it up).
4. Re-run `./render.sh` to regenerate both MP4 variants.
5. Re-import into Resolve and re-conform Scene 4.

## Future work — keynote-specific scenes

This 30-second demo is a category opener. The keynote will need:

- 6 ad films (`SnP_<topic>.mp4`) — see launch plan
- 5 launch speeches (sub-compositions per speaker)
- Manifest scene ("Business infrastructure is now everyone's right.")
- Closing answer reprise ("Artık yalnız değilsin.")

Each will live as its own HyperFrames composition (per
`hyperframes init` scaffold) and follow the same pipeline.
