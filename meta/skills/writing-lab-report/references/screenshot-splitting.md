# Screenshot Splitting Workflow

When a full-page screenshot is too tall for readable inline display in a
Typst report, split it into per-section crops. This file covers the
general crop mechanics — how to get the section _boundary coordinates_ in
the first place depends on what you're screenshotting (a browser page, a
terminal, an IDE). Use the tool's inspect/console (for a web page) or the
selection bounds (for an image editor) to read each section's top/bottom
position in CSS pixels or capture pixels.

## Step 1: Get section coordinates

You need, for each section: its top/bottom pixel position relative to the
captured area, at the same scale the full screenshot was taken at. State
whether the numbers are capture pixels or CSS pixels.

## Step 2: Calculate scale factor

```
scale = full_screenshot_height / captured_area_height
```

Where `captured_area_height` is the height of the region that was actually
captured (for a full-page screenshot, the page's full scroll height), not the
bottom edge of the last section. If the coordinates from Step 1 are already
in the screenshot's own pixels, use `scale = 1`.

## Step 3: Crop with Python/Pillow

`pip install --break-system-packages Pillow` if not already available (no
other tool needed — this avoids a system dependency like ImageMagick, which
may not be installed).

```python
from PIL import Image

im = Image.open("full-screenshot.png")
# box = (left, top, right, bottom), in the full screenshot's own pixels
im.crop((0, top, im.width, bottom)).save("section-name.png")
```

- `top`/`bottom`: `section.top * scale` / `section.bottom * scale` from Step 1/2.
- Crop full-width (`left=0`, `right=im.width`) unless the section itself is narrower.

Add margin (~30-50px in screenshot coordinates) above/below each crop so
borders/gaps between sections are visible.

## Tip: verify crops quickly

```python
from PIL import Image
import glob

for f in glob.glob("assets/ss-*-*.png"):
    print(f, Image.open(f).size)
```

Look for reasonable aspect ratios — a section crop should be wider than
it is tall for a desktop capture, and roughly square to portrait for a
narrower one.
