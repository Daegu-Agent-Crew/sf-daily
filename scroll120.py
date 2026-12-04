from PIL import Image
import os

base = "episodes/sf-daily-120-artist-of-the-beautiful"
srcs = [base + "/page-01.png", base + "/page-02.png", base + "/page-03.png"]
pages = [Image.open(s).convert("RGB") for s in srcs]
w = pages[0].width
total_h = sum(p.height for p in pages)
canvas = Image.new("RGB", (w, total_h), "white")
y = 0
for p in pages:
    canvas.paste(p, (0, y))
    y += p.height
out = base + "/scroll.png"
canvas.save(out, optimize=True)
print("pages:", [p.size for p in pages])
print("scroll:", canvas.size, os.path.getsize(out))
