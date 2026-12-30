"""Restore the verified six-input seed from the repository's compressed parts."""
from pathlib import Path
import gzip
import hashlib
import json
import os
import shutil

archive = Path(os.environ.get("LAA_SRC", Path(__file__).resolve().parents[2] / "backup"))
source = archive / "results" / "tripotent_isolated_m6"
manifest = json.loads((source / "manifest.json").read_text(encoding="utf-8"))
payload = bytearray()
for p in manifest["parts"]:
    chunk = (source / p["file"]).read_bytes()
    assert len(chunk) == p["gzip_bytes"] and hashlib.sha256(chunk).hexdigest() == p["sha256"]
    data = gzip.decompress(chunk)
    assert len(data) == p["bytes"]
    payload.extend(data)
assert len(payload) == manifest["restored_bytes"]
assert hashlib.sha256(payload).hexdigest() == manifest["restored_sha256"]
Path("T6.dvar").write_bytes(payload)
for m in range(2, 6):
    shutil.copyfile(archive / "results" / f"tripotent_isolated_m{m}.tsv", f"normals_{m}.tsv")
bases = archive / "results" / "quadripotent_4.tsv"
rows = [line.split("\t")[3].strip() for line in bases.read_text(encoding="utf-8").splitlines() if line.startswith("4\t")]
assert len(rows) == 7701
Path("Q4_bases.tsv").write_text("\n".join(rows) + "\n", encoding="ascii")
print("Verified 10,016,439 six-input records and prepared 7,701 four-input bases.")
