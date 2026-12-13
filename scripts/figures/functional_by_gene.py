#!/usr/bin/env python3
"""One row per protein-coding gene (longest protein): eggNOG-mapper and InterProScan results."""
import collections, glob, gzip, re
from pathlib import Path

W = Path.home() / "projetos/asf/jatai/anotacao/funcional_egapx"
REL = Path(__file__).resolve().parents[2] / "release"
genes = [l.rstrip("\n").split("\t") for l in open(W / "gene2protein_longest.tsv")][1:]
egg = {}
for line in open(glob.glob(str(W / "eggnog/*.emapper.annotations"))[0]):
    if not line.startswith("#"):
        f = line.rstrip("\n").split("\t")
        egg[f[0]] = f
ips = collections.defaultdict(lambda: collections.defaultdict(set))
for line in open(glob.glob(str(W / "interproscan6/*.tsv"))[0]):
    f = line.rstrip("\n").split("\t")
    d = ips[f[0]]
    if f[3] == "Pfam":
        d["pfam"].add(f[4])
    if f[3] == "SignalP":
        d["signal"].add(f"1-{f[7]}")
    if f[3] == "Phobius" and f[4] == "TRANSMEMBRANE":
        d["tm"].add((f[6], f[7]))
    if len(f) > 11 and f[11].startswith("IPR"):
        d["ipr"].add(f[11])
    if len(f) > 13:
        d["go"].update(re.findall(r"GO:\d{7}", f[13]))
head = ["gene_id", "protein_id", "length_aa", "eggnog_name", "eggnog_description", "COG", "KEGG_KO", "KEGG_pathway",
        "eggnog_GO", "eggnog_Pfam", "InterPro", "InterProScan_Pfam", "InterProScan_GO", "signal_peptide",
        "TM_helices"]
with gzip.open(REL / "Tang_EGAPx.functional_by_gene.tsv.gz", "wt") as out:
    out.write("\t".join(head) + "\n")
    for gene, pid, length in genes:
        e = egg.get(pid)
        d = ips.get(pid, {})
        row = [gene, pid, length] + [e[i] if e else "-" for i in (8, 7, 6, 11, 12, 9, 20)]
        row += [",".join(sorted(d.get(k, ()))) or "-" for k in ("ipr", "pfam", "go", "signal")]
        row.append(str(len(d.get("tm", ()))))
        out.write("\t".join(row) + "\n")
print("genes", len(genes), "with InterProScan", len(ips), "with eggNOG", len(egg))
