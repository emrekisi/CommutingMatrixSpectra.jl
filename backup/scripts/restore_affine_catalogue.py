"""Restore the six-tripotent positive-dimensional TSV (Python standard library)."""
import hashlib
import json
import tempfile
import gzip
import sys
from pathlib import Path

def restore(directory):
    directory = Path(directory).resolve()
    manifest = json.loads((directory / "manifest.json").read_text(encoding="utf-8"))
    with tempfile.TemporaryDirectory(dir=directory.parent) as work:
        archive = Path(work) / "atlas.tsv.gz"
        text = Path(work) / "atlas.tsv"
        compressed = hashlib.sha256()
        with archive.open("wb") as out:
            for part in manifest["parts"]:
                name = part["file"]
                if Path(name).name != name:
                    raise ValueError("Invalid part filename")
                data = (directory / name).read_bytes()
                if len(data) != part["bytes"] or hashlib.sha256(data).hexdigest() != part["sha256"]:
                    raise ValueError("Input part checksum mismatch: " + name)
                out.write(data)
                compressed.update(data)
        if compressed.hexdigest() != manifest["gzip_sha256"]:
            raise ValueError("Compressed stream checksum mismatch")
        expanded = hashlib.sha256()
        with gzip.open(archive,"rb") as inp, text.open("wb") as out:
            while block := inp.read(1024 * 1024):
                out.write(block)
                expanded.update(block)
        if expanded.hexdigest() != manifest["expanded_sha256"]:
            raise ValueError("Output checksum mismatch")
        target = directory.parent / "affine_catalogue_tripotent_6.tsv"
        if target.exists():
            with target.open("rb") as old:
                existing = hashlib.sha256()
                while block := old.read(1024*1024):
                    existing.update(block)
            if existing.digest() != expanded.digest():
                raise FileExistsError(f"{target} exists and differs")
        else:
            text.replace(target)
        print(f"{target.name} {target.stat().st_size} bytes; SHA-256 {expanded.hexdigest()}")

if __name__ == "__main__":
    root = Path(__file__).resolve().parents[1] / "results" / "affine_catalogue_tripotent_6"
    restore(sys.argv[1] if len(sys.argv) > 1 else root)

