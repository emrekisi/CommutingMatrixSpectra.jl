"""Export each paper's item table from the manuscript concordance (openpyxl)."""
import argparse
import csv
import io
from collections import defaultdict
from pathlib import Path

from openpyxl import load_workbook


ROOT = Path(__file__).resolve().parents[2]


def exported_tables():
    """Validate source identifiers and counts before preparing any output."""
    book = load_workbook(ROOT / "docs" / "Literature_Concordance.xlsx", read_only=True, data_only=True)
    try:
        sources = {row[0]: row[7] for row in book["Sources"].iter_rows(min_row=5, values_only=True)}
        rows = book["Concordance"].iter_rows(min_row=4, values_only=True)
        header = next(rows)
        items = defaultdict(list)
        for row in rows:
            items[row[0]].append(row)
    finally:
        book.close()

    destinations = {}
    for page in sorted((ROOT / "literature").glob("*/README.md")):
        heading = page.read_text(encoding="utf-8").splitlines()[0].split()
        if len(heading) < 2 or heading[1] not in sources:
            continue
        source_id = heading[1]
        if source_id in destinations:
            raise ValueError(f"Two pages claim {source_id}")
        destinations[source_id] = page.with_name("items.tsv")
    if set(items) != set(sources) or set(destinations) != set(sources):
        raise ValueError("Source IDs in the workbook, its item table and the paper pages must agree")

    tables = {}
    for source_id, path in destinations.items():
        if len(items[source_id]) != sources[source_id]:
            raise ValueError(f"Item count differs from the Sources sheet for {source_id}")
        stream = io.StringIO(newline="")
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(header)
        writer.writerows(items[source_id])
        tables[path] = stream.getvalue()
    return tables


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="compare the published tables without writing")
    args = parser.parse_args()
    tables = exported_tables()
    outdated = [p for p, data in tables.items() if not p.exists() or p.read_text(encoding="utf-8") != data]
    if args.check and outdated:
        raise SystemExit("Outdated item tables:\n" + "\n".join(str(p.relative_to(ROOT)) for p in outdated))
    for path in outdated:
        path.write_bytes(tables[path].encode("utf-8"))
    print(f"Verified {len(tables)} paper tables against Literature_Concordance.xlsx")
