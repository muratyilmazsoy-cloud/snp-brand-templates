#!/usr/bin/env bash
# ============================================================
# SnP Brand Templates — render driver
# ============================================================
# Renders the 30-second "Business Infrastructure" demo to MP4
# in two aspect ratios:
#   - horizontal.mp4 · 1920x1080 (landscape, default index.html)
#   - vertical.mp4   · 1080x1920 (portrait,  index.portrait.html)
#
# Strategy:
#   1. If HyperFrames CLI is available (npm install -D hyperframes),
#      use it for both renders. This is the supported path.
#   2. Otherwise, print a clear message and exit non-zero.
#      (FFmpeg+puppeteer fallback intentionally not implemented —
#       it bypasses GSAP timeline orchestration and would produce
#       a lower-fidelity output that misleads keynote planning.)
#
# Outputs land in ./renders/.
# ============================================================

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="${ROOT}/renders"
mkdir -p "${OUT_DIR}"

HF_BIN="${ROOT}/node_modules/.bin/hyperframes"

render_one() {
  local label="$1"
  local source="$2"
  local out="$3"

  echo "→ rendering ${label}: ${source} → ${out}"

  if [[ -x "${HF_BIN}" ]]; then
    # HyperFrames discovers index.html via hyperframes.json paths.
    # For the portrait variant we temporarily swap the entry file.
    (
      cd "${ROOT}"
      if [[ "${source}" != "index.html" ]]; then
        cp index.html "index.landscape.bak.html"
        cp "${source}" index.html
      fi
      "${HF_BIN}" render -o "${out}" || HF_FAIL=1
      if [[ "${source}" != "index.html" ]]; then
        mv "index.landscape.bak.html" index.html
      fi
      if [[ "${HF_FAIL:-0}" -ne 0 ]]; then
        echo "   ! HyperFrames CLI render failed for ${label}."
        return 1
      fi
    )
  else
    echo "   ! HyperFrames CLI not found at ${HF_BIN}."
    echo "     Run: npm install -D hyperframes"
    return 2
  fi
}

echo "============================================================"
echo " SnP Brand Templates · render"
echo " HyperFrames CLI: ${HF_BIN}"
echo " Outputs:         ${OUT_DIR}"
echo "============================================================"

if [[ ! -x "${HF_BIN}" ]]; then
  echo "HyperFrames CLI is not installed in node_modules."
  echo "Install with: npm install -D hyperframes"
  echo "Then re-run this script."
  exit 1
fi

render_one "horizontal (1920x1080)" "index.html"          "${OUT_DIR}/horizontal.mp4"
render_one "vertical   (1080x1920)" "index.portrait.html" "${OUT_DIR}/vertical.mp4"

echo "============================================================"
echo " Done. Files:"
ls -lh "${OUT_DIR}"/*.mp4 2>/dev/null || echo " (no outputs written)"
echo "============================================================"
