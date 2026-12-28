"""Makes the bundled fonts from IBM Plex Sans Arabic (needs fonttools).

Usage: python3 tool/subset_fonts.py DIRECTORY_WITH_THE_ORIGINAL_TTF_FILES

Every visitor downloads the fonts before the first page shows, so letters the
apps never use and hints meant for old screens are left out. The fonts carry
another name because the licence reserves "Plex" for unchanged files.
"""

import sys
from pathlib import Path

from fontTools.subset import Options, Subsetter
from fontTools.ttLib import TTFont

NAME = "Hatap Sans Arabic"
WEIGHTS = ("Regular", "SemiBold", "Bold")
RANGES = """
0020-007E 00A0-00FF 0131 0152-0153 0600-06FF 200B-200F 2010-2027 202A-202E 2030
2032-2033 2039-203A 2044 2066-2069 20AC 2122 2190-2193 2212 2215 2248 2260
2264-2265 25CC
"""

source = Path(sys.argv[1])
target = Path(__file__).parent.parent / "packages/design_system/lib/fonts"

letters = set()
for item in RANGES.split():
    first, _, last = item.partition("-")
    letters |= set(range(int(first, 16), int(last or first, 16) + 1))

options = Options()
options.layout_features = ["*"]
options.hinting = False
options.name_IDs = ["*"]
options.drop_tables += ["meta"]

for weight in WEIGHTS:
    font = TTFont(source / f"IBMPlexSansArabic-{weight}.ttf")
    subsetter = Subsetter(options)
    subsetter.populate(unicodes=letters)
    subsetter.subset(font)
    # The copyright and licence entries stay as they are.
    for entry in font["name"].names:
        if entry.nameID in (1, 3, 4, 6, 16):
            text = str(entry)
            for old, new in (
                ("IBM Plex Sans Arabic", NAME),
                ("IBMPlexSansArabic", NAME.replace(" ", "")),
            ):
                text = text.replace(old, new)
            entry.string = text
    file = target / f"HatapSansArabic-{weight}.ttf"
    font.save(file)
    print(file.name, file.stat().st_size // 1024, "KB")
