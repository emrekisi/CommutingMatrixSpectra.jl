"""Reconstruct the published signed ternary normal catalogue (Python standard library)."""
import gzip
import hashlib
import json
from pathlib import Path
import tempfile
import sys

def restore(directory):
    directory = Path(directory).resolve()
    manifest = json.loads((directory / "manifest.json").read_text(encoding="utf-8"))
    output = directory.parent / "tripotent_isolated_m6.dvar"
    with tempfile.NamedTemporaryFile(dir=directory.parent, delete=False) as stream:
        staged = Path(stream.name)
    digest = hashlib.sha256()
    size = 0
    try:
        with staged.open("wb") as stream:
            for row in manifest["parts"]:
                name = row["file"]
                if Path(name).name != name:
                    raise ValueError("Invalid part filename")
                payload = (directory / name).read_bytes()
                if len(payload) != row["gzip_bytes"] or hashlib.sha256(payload).hexdigest() != row["sha256"]:
                    raise ValueError("Checksum mismatch in " + name)
                data = gzip.decompress(payload)
                if len(data) != row["bytes"]:
                    raise ValueError("Unexpected decompressed size in " + name)
                stream.write(data)
                digest.update(data)
                size += len(data)
        if size != manifest["restored_bytes"] or digest.hexdigest() != manifest["restored_sha256"]:
            raise ValueError("Restored catalogue checksum mismatch")
        if output.exists():
            if output.stat().st_size != size or hashlib.sha256(output.read_bytes()).digest() != digest.digest():
                raise FileExistsError(f"{output} already exists and differs")
        else:
            staged.replace(output)
        print(f"{output.name}  {size} bytes  SHA-256 {digest.hexdigest()}")
    finally:
        staged.unlink(missing_ok=True)

if __name__ == "__main__":
    default = Path(__file__).resolve().parents[1] / "results" / "tripotent_isolated_m6"
    restore(sys.argv[1] if len(sys.argv) > 1 else default)

