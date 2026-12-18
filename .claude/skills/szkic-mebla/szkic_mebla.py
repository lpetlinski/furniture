#!/usr/bin/env python3
"""Szkic poglądowy mebla z fazy analizy: generowanie z <mebel>/spec/szkic.py i eksport do PNG.

Użycie (z korzenia repozytorium):
    python3 .claude/skills/szkic-mebla/szkic_mebla.py <katalog_mebla> [--preview]

Działanie:
  1. uruchamia `python3 <katalog_mebla>/spec/szkic.py <katalog_mebla>/spec/szkic.html` (plik w repo,
     commitowany razem ze szkic.py) i kopiuje wynik do $CEZ_ARTIFACTS_DIR/<nazwa_mebla>-szkic.html,
     jeśli ta zmienna jest ustawiona (podgląd w sesji),
  2. z --preview: wycina z HTML pierwszy element <svg>...</svg>, zapisuje go do pliku tymczasowego
     i konwertuje do <katalog_mebla>/spec/preview.png komendą:
         rsvg-convert --background-color=white -o <katalog>/spec/preview.png <szkic.svg>
     Brak rsvg-convert (pakiet librsvg2-bin) to błąd: skrypt kończy się kodem 2 i komunikatem,
     nie pomija tego kroku.

Sam Python 3 (stdlib).
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

KONWERTER = "rsvg-convert"
INSTALACJA = "sudo apt install librsvg2-bin   (Debian/Ubuntu; macOS: brew install librsvg)"


def blad(msg, kod=1):
    print(f"BŁĄD: {msg}", file=sys.stderr)
    sys.exit(kod)


def wytnij_svg(html):
    m = re.search(r"<svg\b.*?</svg>", html, re.S)
    if not m:
        blad("w wygenerowanym HTML nie ma elementu <svg>...</svg>")
    svg = m.group(0)
    # encje tylko-HTML (np. &nbsp;) zepsułyby konwersję, więc SVG musi być poprawnym XML
    try:
        ET.fromstring(svg)
    except ET.ParseError as e:
        blad(f"SVG ze szkicu nie jest poprawnym XML ({e}); w tekstach używaj tylko encji XML "
             "(&amp; &lt; &gt; &quot; &apos;) albo znaków Unicode")
    return '<?xml version="1.0" encoding="UTF-8"?>\n' + svg


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("katalog", help="katalog mebla, np. polki_pokoj")
    ap.add_argument("--preview", action="store_true",
                    help="dodatkowo zapisz <katalog>/spec/preview.png (zamknięcie fazy analizy i każda późniejsza zmiana)")
    a = ap.parse_args()

    katalog = a.katalog.rstrip("/")
    nazwa = os.path.basename(os.path.abspath(katalog))
    skrypt = os.path.join(katalog, "spec", "szkic.py")
    if not os.path.isfile(skrypt):
        blad(f"brak {skrypt}; utwórz go z szablonu .claude/skills/szkic-mebla/szablon_szkic.py")

    wyjscie = os.path.join(katalog, "spec", "szkic.html")
    artefakty = os.environ.get("CEZ_ARTIFACTS_DIR")

    # konwerter sprawdzamy PRZED generowaniem, żeby nie było wrażenia, że krok się udał
    if a.preview and not shutil.which(KONWERTER):
        blad(f"brak narzędzia `{KONWERTER}`, więc nie da się zrobić spec/preview.png. "
             f"Powiedz o tym użytkownikowi i poproś o instalację: {INSTALACJA}", 2)

    r = subprocess.run([sys.executable, skrypt, wyjscie])
    if r.returncode != 0:
        blad(f"{skrypt} zakończył się kodem {r.returncode}")
    with open(wyjscie, encoding="utf-8") as f:
        svg = wytnij_svg(f.read())
    print(f"szkic: {wyjscie}")
    if artefakty:
        kopia = os.path.join(artefakty, f"{nazwa}-szkic.html")
        os.makedirs(artefakty, exist_ok=True)
        shutil.copyfile(wyjscie, kopia)
        print(f"podgląd: {kopia}")
    else:
        print("uwaga: brak $CEZ_ARTIFACTS_DIR, szkic jest tylko w repo")

    if a.preview:
        png = os.path.join(katalog, "spec", "preview.png")
        with tempfile.TemporaryDirectory() as tmp:
            plik_svg = os.path.join(tmp, f"{nazwa}-szkic.svg")
            with open(plik_svg, "w", encoding="utf-8") as f:
                f.write(svg)
            r = subprocess.run([KONWERTER, "--background-color=white", "-o", png, plik_svg])
        if r.returncode != 0:
            blad(f"{KONWERTER} zakończył się kodem {r.returncode}")
        print(f"preview: {png}")


if __name__ == "__main__":
    main()
