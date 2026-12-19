"""Convert a CompareM aai_summary.tsv file to a symmetric mean AAI matrix."""
import argparse
import csv
import math
import sys


def read_pairs(stream):
    reader = csv.DictReader(stream, delimiter="\t")
    required = {"#Genome A", "Genome B", "Mean AAI"}
    if not required.issubset(reader.fieldnames or []):
        raise ValueError("Expected CompareM columns #Genome A, Genome B and Mean AAI")
    genomes = set()
    pairs = {}
    for row in reader:
        a, b = row["#Genome A"], row["Genome B"]
        if not a or not b or a == b:
            raise ValueError(f"Invalid pair at line {reader.line_num}")
        value = float(row["Mean AAI"])
        if not math.isfinite(value) or not 0 <= value <= 100:
            raise ValueError(f"Invalid mean AAI at line {reader.line_num}")
        key = tuple(sorted((a, b)))
        if key in pairs:
            raise ValueError(f"Duplicate pair at line {reader.line_num}")
        pairs[key] = value
        genomes.update(key)
    n = len(genomes)
    if n < 2 or len(pairs) != n * (n - 1) // 2:
        raise ValueError("Expected a complete set of pairwise AAI values")
    return sorted(genomes), pairs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("summary", help="CompareM aai/aai_summary.tsv")
    args = parser.parse_args()
    with open(args.summary, encoding="utf-8-sig", newline="") as stream:
        genomes, pairs = read_pairs(stream)
    writer = csv.writer(sys.stdout, delimiter="\t", lineterminator="\n")
    writer.writerow(["genome", *genomes])
    for a in genomes:
        writer.writerow([a] + [
            100 if a == b else pairs[tuple(sorted((a, b)))] for b in genomes
        ])


if __name__ == "__main__":
    main()
