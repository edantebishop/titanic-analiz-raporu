#!/usr/bin/env python3
"""Inject responsive CSS/JS into nbconvert HTML exports."""

from __future__ import annotations

import argparse
from pathlib import Path

MARKER = "veri-analiz-responsive"
CSS_LINK = '<link rel="stylesheet" href="{href}">'
RESPONSIVE_JS = """<script>
(function () {
  function resizePlotly() {
    if (!window.Plotly) return;
    document.querySelectorAll(".plotly-graph-div").forEach(function (el) {
      try { Plotly.Plots.resize(el); } catch (e) {}
    });
  }
  window.addEventListener("resize", resizePlotly);
  window.addEventListener("load", resizePlotly);
})();
</script>"""


def patch_html(path: Path, css_href: str) -> None:
    html = path.read_text(encoding="utf-8")
    if MARKER in html:
        return

    link = CSS_LINK.format(href=css_href)
    inject_head = f'<!-- {MARKER} -->\n{link}\n'
    inject_body = f'\n<!-- {MARKER} -->\n{RESPONSIVE_JS}\n'

    if "</head>" in html:
        html = html.replace("</head>", inject_head + "</head>", 1)
    if "</body>" in html:
        html = html.replace("</body>", inject_body + "</body>", 1)

    path.write_text(html, encoding="utf-8")
    print(f"Patched: {path}")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("html_file", type=Path)
    parser.add_argument("--css-href", default="assets/responsive.css")
    args = parser.parse_args()
    patch_html(args.html_file, args.css_href)


if __name__ == "__main__":
    main()
