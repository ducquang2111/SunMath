"""Resolve current and pre-reorganization PDF paths."""
from pathlib import Path
import unicodedata

ROOT = Path(__file__).resolve().parents[1]

def resolve_pdf_path(value):
    if not value:
        return value
    original = Path(value)
    if original.is_file():
        return str(original)
    candidate = ROOT / str(value).replace(chr(92), "/")
    if candidate.is_file():
        return str(candidate)
    # Match a legacy path by its exact filename only when unambiguous.
    normalize = lambda s: unicodedata.normalize("NFC", s).casefold()
    filename = normalize(str(value).replace(chr(92), "/").split("/")[-1])
    matches = [p for p in (ROOT / "content").rglob("*.pdf")
               if normalize(p.name) == filename]
    return str(matches[0]) if len(matches) == 1 else value
