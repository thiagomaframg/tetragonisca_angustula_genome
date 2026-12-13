#!/usr/bin/env python3
"""One protein per gene (the longest), from an EGAPx GFF3 and protein FASTA."""
import sys
gff, faa, out_faa, out_tsv = sys.argv[1:]
attr = lambda s: dict(f.split("=", 1) for f in s.split(";") if "=" in f)
parent, cds = {}, {}
for line in open(gff):
    if line.startswith("#"):
        continue
    c = line.rstrip("\n").split("\t")
    a = attr(c[8])
    if c[2] == "CDS":
        cds[a.get("protein_id", a.get("Name"))] = a["Parent"]
    elif "ID" in a and "Parent" in a:
        parent[a["ID"]] = a["Parent"]
seqs, pid = {}, None
for line in open(faa):
    if line.startswith(">"):
        pid = line[1:].split()[0]
        seqs[pid] = []
    else:
        seqs[pid].append(line.strip())
best, lost = {}, []
for pid, s in seqs.items():
    key = pid if pid in cds else next((k for k in cds if k and k in pid.split("|")), None)
    if key is None:
        lost.append(pid)
        continue
    gene = parent.get(cds[key], cds[key])
    s = "".join(s)
    if gene not in best or len(s) > len(best[gene][1]):
        best[gene] = (pid, s)
with open(out_faa, "w") as f, open(out_tsv, "w") as t:
    t.write("gene_id\tprotein_id\tlength_aa\n")
    for gene, (pid, s) in best.items():
        f.write(f">{pid}\n{s.rstrip('*')}\n")
        t.write(f"{gene}\t{pid}\t{len(s.rstrip('*'))}\n")
print(f"proteins={len(seqs)} genes={len(best)} unassigned={len(lost)}")
