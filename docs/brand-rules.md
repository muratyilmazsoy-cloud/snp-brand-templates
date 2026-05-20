# Brand rules — locked

This file is the canonical brand summary for the templates in this
repo. Source of truth: `~/.claude/CLAUDE.md` and the SnP project
`CLAUDE.md`. If a value here disagrees with those documents, those
documents win.

## Locked colours

| Token              | Value     | Use                              |
|--------------------|-----------|----------------------------------|
| `--snp-navy`       | `#030b18` | Primary background               |
| `--snp-cyan`       | `#4ab8ff` | Accent / highlight               |
| `--snp-white`      | `#f0f4ff` | Text / hero                      |
| `--vortex-deep`    | `#061224` | Shadow / deep field (LUT approx) |
| `--vortex-glow`    | `#5ec7ff` | Mid-tone glow (LUT approx)       |
| `--vortex-highlight` | `#e8f0ff` | Spec highlight (LUT approx)     |

These three SnP colours are **locked**. Do not introduce new brand
colours into compositions without explicit approval.

## Brand name spelling

- ✅ **Standards And Partners** (with "And")
- ✅ **SnP** (short form)
- ❌ Standards & Partners (with "&") — do not use

## Forbidden words / framings

These are explicitly out of bounds in user-facing copy and scene
narration:

- "evrim" / "evolution" — use Usta/Atölye and Köklü Ağaç metaphors
- "COT methodology" / "COT is our methodology" — LOT (formerly COT)
  is a diagnostic protocol, not a methodology, and lives outside the
  AUROCH catalogue
- "Layer 9 KARMA" / "Layer 9 audit layer" — KARMA is a universal
  slogan, not an architectural layer. The technical equivalent is
  Olgu Defteri (event_outbox + RFC-006 hash chain)
- "nervous system" as the Operasyon 4.0 metaphor — Op 4.0 is the
  system that replaces departments, not the nervous system
- "single admin panel" / "tek admin panel" — the platform uses a
  Microsoft 365-style multi-subdomain pattern
- "hizmet rejimi = abonelik" — CAR (Customer Approach Regime) is a
  relationship playbook, not a subscription

## Anchor phrases (7)

The keynote and brand surfaces can use any of these as overlay,
caption, or chapter break. They are not interchangeable — pick the
one that fits the scene's role.

1. **"Every action has a karma."** — universal slogan
2. **"We didn't invent it. We made it visible."** — positioning
3. **"Business infrastructure is now everyone's right."** — manifesto
4. **"Trust and run."** — tagline
5. **"Siz işinizi yapın."** — B2B pipeline
6. **"Artık yalnız değilsin."** — closing answer (TR market)
7. **"Herkes herkese suflör."** — Karşılıklı Suflör Doktrini

## Bookend questions

- TR opening: **"Hep böyle mi kalacağım?"** — only in Türkçe market
- TR closing: **"Artık yalnız değilsin."**

For the global / English-first audience, do not back-translate the
opening question. Lead with the slogan + positioning line instead.

## Composition checklist (before shipping a scene)

- [ ] Background is `--snp-navy`, not a near-black
- [ ] Accent colour is `--snp-cyan`, not a random blue
- [ ] Headlines use Inter (mapped by HyperFrames)
- [ ] No forbidden words in narration or supers
- [ ] At least one anchor phrase appears or is implied
- [ ] Mascot (if shown) is the placeholder SVG until the final
      illustration is approved
- [ ] Wordmark spelled "Standards And Partners"
- [ ] Run `npx hyperframes lint` — 0 errors required
