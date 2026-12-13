#!/usr/bin/env python3
"""Rename the 2024 repeat and ncRNA results to GenBank accessions and write soft/hard-masked genomes.

usage: prepare_release_files.py PROJECT_DIR OUT_DIR
"""
import glob, gzip, json, re, sys
B, out = sys.argv[1:]
A = f"{B}/anotacao"
ncbi = f"{B}/ncbi_dataset/data/GCA_036937485.2"
acc = {}
for line in open(f"{ncbi}/sequence_report.jsonl"):
    r = json.loads(line)
    acc[r["sequenceName"]] = r["genbankAccession"]
key = {k.split("_size")[0]: v for k, v in acc.items()}
pat = re.compile(r"scaffold\d+(?:[_|]size\d+)?")
dropped = set()

def rename(src, dst):
    n = 0
    with open(src) as f, gzip.open(dst, "wt") as o:
        for line in f:
            m = pat.search(line)
            if m:
                k = re.split(r"[_|]size", m.group())[0]
                if k not in key:
                    dropped.add(m.group())
                    continue
                line = pat.sub(key[k], line)
                n += 1
            o.write(line)
    print(dst, n)

rm = glob.glob(f"{A}/repeatmasker_run/abril24/*.fasta")
stem = f"{A}/repeatmasker_run/abril24/jatai_genome_v2_scaffolds_1k.fasta"
rename(stem + ".out", f"{out}/Tang_repeats.RepeatMasker.out.gz")
rename(stem + ".out.gff", f"{out}/Tang_repeats.RepeatMasker.gff.gz")
rename(f"{A}/infernal_run/maio24/infernal.tblout", f"{out}/Tang_ncRNA.infernal.tblout.gz")
rename(f"{A}/tRNAscan_run/maio24/jatai_tRNAscan.gff", f"{out}/Tang_tRNA.tRNAscan.gff3.gz")
rename(f"{A}/tRNAscan_run/maio24/jatai_tRNAscan.out", f"{out}/Tang_tRNA.tRNAscan.out.gz")

iv = {}
with gzip.open(f"{out}/Tang_repeats.RepeatMasker.out.gz", "rt") as f, gzip.open(f"{out}/Tang_repeats.bed.gz", "wt") as bed:
    for line in f:
        p = line.split()
        if not p or not p[0].isdigit():
            continue
        s, e = int(p[5]) - 1, int(p[6])
        iv.setdefault(p[4], []).append((s, e))
        bed.write(f"{p[4]}\t{s}\t{e}\t{p[9]}\t{p[0]}\t{'-' if p[8] == 'C' else '+'}\t{p[10]}\n")

seqs, name = {}, None
for line in open(glob.glob(f"{ncbi}/*_genomic.fna")[0]):
    if line.startswith(">"):
        name = line[1:].split()[0]
        seqs[name] = []
    else:
        seqs[name].append(line.strip().upper())
total = masked = 0
with gzip.open(f"{out}/Tang_genome.softmasked.fna.gz", "wt") as soft, gzip.open(f"{out}/Tang_genome.hardmasked.fna.gz", "wt") as hard:
    for name, parts in seqs.items():
        s = bytearray("".join(parts), "ascii")
        h = bytearray(s)
        for a, b in iv.get(name, []):
            assert b <= len(s), (name, a, b, len(s))
            s[a:b] = s[a:b].lower()
            h[a:b] = b"N" * (b - a)
        total += len(s)
        masked += sum(1 for c in s if 97 <= c <= 122)
        for fh, v in ((soft, s), (hard, h)):
            t = v.decode()
            fh.write(f">{name}\n" + "".join(t[i:i + 80] + "\n" for i in range(0, len(t), 80)))
print(f"sequences={len(seqs)} length={total} masked={masked} ({100 * masked / total:.2f}%) dropped={sorted(dropped)}")
