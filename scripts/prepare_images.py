import sys  
from pathlib import Path  
from PIL import Image, ImageOps

src, dst = Path(sys.argv[1]), Path(sys.argv[2])  
dst.mkdir(parents=True, exist_ok=True)  
files = [f for f in sorted(src.iterdir())  
         if f.suffix.lower() in {".jpg", ".jpeg", ".png"}]  
for i, f in enumerate(files, 1):  
    with Image.open(f) as im:  
        im = ImageOps.exif_transpose(im).convert("RGB")  
        im.thumbnail((2400, 2400))  
        im.save(dst / f"{i:03d}.jpg", "JPEG", quality=85, optimize=True)
