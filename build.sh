#!/usr/bin/env bash
set -euo pipefail
mkdir -p public
cat parts/strike-0{0..8} > public/index.html
echo "dc2adde88a0790e4ff3af98b775164c90b098cf9e0ce57e93773be884f6d4340  public/index.html" | sha256sum -c -
# Add the deployment credit to the main menu without modifying upstream assets.
python3 - <<'PY'
from pathlib import Path
p = Path("public/index.html")
html = p.read_text(encoding="utf-8")
marker = '    <footer class="foot">${this.navigation(!1)}'
assert html.count(marker) == 1, "Main menu template changed"
credit = '''<div class="host-credit" aria-label="Web edition credits">
        <small>HOSTED &amp; DESIGNED BY</small>
        <a href="https://samertall.com/" target="_blank" rel="noopener noreferrer">Samer Tallauze<span>samertall.com</span></a>
      </div>'''
html = html.replace(marker, marker + "\n      " + credit, 1)
css = '''<style>
body[data-screen="home"] .host-credit{display:flex;flex-direction:column;align-items:flex-start;gap:.32em;padding:.45em .8em;border-left:2px solid #fa3d25;color:#fff;background:#07121970;text-shadow:0 2px 8px #0006;line-height:1.15}
.host-credit small{font-weight:700;font-size:.69em;letter-spacing:.15em;color:#e2e8eb}
.host-credit a{display:block;font-size:1.12em;font-weight:800;letter-spacing:.025em;color:#fff;text-decoration:none;pointer-events:auto}
.host-credit a span{display:block;font-size:.78em;font-weight:600;letter-spacing:.03em;color:#dfe6eb;margin-top:.26em}
.host-credit a:hover,.host-credit a:focus-visible{color:#ff745f;outline-offset:3px}
@media(pointer:coarse),(max-width:980px){body[data-screen="home"] .host-credit{margin-right:auto}}
</style>'''
assert html.count("</head>") == 1, "HTML head changed"
html = html.replace("</head>", css + "\n</head>", 1)
html = html.replace("## Production credits\n", "## Production credits\n\n- Web edition hosted and designed by Samer Tallauze — https://samertall.com/\n- Original STRIKE Football game by Atlas — https://atlasscales.app/strike\n", 1)
p.write_text(html, encoding="utf-8")
PY
