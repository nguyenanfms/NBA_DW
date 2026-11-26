"""Render each executed code cell of a notebook as a Jupyter-like PNG (In [n] + code + outputs).

usage: python render_cells.py <notebook.ipynb> <out_dir>
Writes <out_dir>/in<NN>.png, NN = execution count.
"""
import base64
import io
import os
import re
import sys

import nbformat
from PIL import Image, ImageDraw, ImageFont
from pygments import lex
from pygments.lexers import PythonLexer
from pygments.styles import get_style_by_name

nb_path, out_dir = sys.argv[1:3]
os.makedirs(out_dir, exist_ok=True)

FS = 20
FONT = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", FS)
FONT_B = ImageFont.truetype("C:/Windows/Fonts/consolab.ttf", FS)
LINE_H = int(FS * 1.35)
W = 1500
GUTTER = 120
PAD = 10
STYLE = get_style_by_name("default")
ANSI = re.compile(r"\x1b\[([0-9;]*)m")
ANSI_COLOR = {"94": (25, 95, 200), "34": (25, 95, 200), "31": (200, 40, 40), "32": (30, 130, 50)}


def tok_color(ttype):
    while ttype not in STYLE.styles or not STYLE.style_for_token(ttype)["color"]:
        if ttype.parent is None:
            return (0, 0, 0), False
        ttype = ttype.parent
    st = STYLE.style_for_token(ttype)
    c = st["color"]
    return tuple(int(c[i:i + 2], 16) for i in (0, 2, 4)), st["bold"]


def text_width(s):
    return FONT.getlength(s)


def code_block(src):
    lines = src.split("\n")
    h = len(lines) * LINE_H + 2 * PAD
    img = Image.new("RGB", (W - GUTTER - 10, h), (247, 247, 247))
    d = ImageDraw.Draw(img)
    d.rectangle([0, 0, img.width - 1, h - 1], outline=(207, 207, 207))
    x, y = PAD, PAD
    for ttype, value in lex(src, PythonLexer()):
        color, bold = tok_color(ttype)
        parts = value.split("\n")
        for k, part in enumerate(parts):
            if k > 0:
                x, y = PAD, y + LINE_H
            if part:
                d.text((x, y), part, font=FONT_B if bold else FONT, fill=color)
                x += text_width(part)
    return img


def text_block(txt):
    lines = txt.rstrip("\n").split("\n")
    img = Image.new("RGB", (W - GUTTER - 10, len(lines) * LINE_H + 6), "white")
    d = ImageDraw.Draw(img)
    for i, line in enumerate(lines):
        color = (0, 0, 0)
        x = PAD
        pos = 0
        for m in ANSI.finditer(line):
            seg = line[pos:m.start()]
            d.text((x, 3 + i * LINE_H), seg, font=FONT, fill=color)
            x += text_width(seg)
            code = m.group(1)
            color = ANSI_COLOR.get(code, (0, 0, 0)) if code not in ("", "0") else (0, 0, 0)
            pos = m.end()
        d.text((x, 3 + i * LINE_H), line[pos:], font=FONT, fill=color)
    return img


def png_block(b64):
    im = Image.open(io.BytesIO(base64.b64decode(b64))).convert("RGB")
    maxw = W - GUTTER - 10
    if im.width > maxw:
        im = im.resize((maxw, round(im.height * maxw / im.width)), Image.LANCZOS)
    return im


nb = nbformat.read(nb_path, as_version=4)
for cell in nb.cells:
    if cell.cell_type != "code":
        continue
    n = cell.execution_count
    blocks = [("In", code_block(cell.source))]
    for o in cell.outputs:
        if o.output_type == "stream":
            blocks.append(("", text_block(o.text)))
        elif o.output_type in ("execute_result", "display_data"):
            data = o.get("data", {})
            label = "Out" if o.output_type == "execute_result" else ""
            if "image/png" in data:
                blocks.append(("", png_block(data["image/png"])))
            elif "text/plain" in data:
                blocks.append((label, text_block(data["text/plain"])))
    H = sum(b.height + 8 for _, b in blocks) + 8
    canvas = Image.new("RGB", (W, H), "white")
    d = ImageDraw.Draw(canvas)
    y = 6
    for label, b in blocks:
        if label == "In":
            d.text((8, y + PAD), f"In [{n}]:", font=FONT, fill=(48, 63, 159))
        elif label == "Out":
            d.text((8, y + 3), f"Out[{n}]:", font=FONT, fill=(216, 67, 21))
        canvas.paste(b, (GUTTER, y))
        y += b.height + 8
    # trim right white space for narrow cells is not needed; keep fixed width like Jupyter
    canvas.save(os.path.join(out_dir, f"in{n:02d}.png"), optimize=True)
print("rendered", sum(1 for c in nb.cells if c.cell_type == "code"))
