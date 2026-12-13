# *Tetragonisca angustula* genome

Annotation files, scripts and summary results for the nuclear and mitochondrial genomes of the jataí, *Tetragonisca angustula*
(Hymenoptera: Apidae: Meliponini).

## Photos

<table>
<tr>
<td align="center" width="33%"><img src="photos/01_worker_at_entrance.jpg" alt="Worker on the rim of the entrance tube" width="260"><br>Worker on the rim of the entrance tube</td>
<td align="center" width="33%"><img src="photos/02_worker_in_flight.jpg" alt="Worker in flight" width="260"><br>Worker in flight</td>
<td align="center" width="33%"><img src="photos/03_worker_on_entrance_tube.jpg" alt="Worker on the entrance tube" width="260"><br>Worker on the entrance tube</td>
</tr>
</table>

## The jataí

Stingless bees (Apidae: Meliponini) comprise more than 600 described species in the tropics and southern subtropics, and are important pollinators of native plants and crops. Brazil alone hosts over 40% of them (about 250 species).

*Tetragonisca angustula* (Latreille) is known in Brazil as *jataí*, a Tupi-Guarani name meaning “little bee”. It occurs across much of Latin America, from Rio Grande do Sul, in southern Brazil, to Chiapas, in Mexico, in environments that range from large forest fragments to major cities. It can nest in almost any small cavity and forages on a broad range of plants, which probably helps explain its success.

It is the most commonly reared stingless bee in Brazil: it is easy to manage, the workers are docile and its honey has a comparatively high market value, so many households earn income from its honey and colonies. In 2024 we published the first genome assembly of the species, a resource for studies of social behaviour and evolution, population genetics and conservation.

*Text based on the introduction of Ferrari et al. (2024), where the references are given.*

### Em português

As abelhas sem ferrão (Apidae: Meliponini) reúnem mais de 600 espécies descritas nas regiões tropicais e no sul das subtropicais, e são importantes polinizadoras de plantas nativas e cultivadas. Só o Brasil abriga mais de 40% delas (cerca de 250 espécies).

*Tetragonisca angustula* (Latreille) é conhecida no Brasil como *jataí*, nome tupi-guarani que significa “abelhinha”. Ocorre em boa parte da América Latina, do Rio Grande do Sul até Chiapas, no México, em ambientes que vão de grandes fragmentos florestais a grandes centros urbanos. Pode nidificar em quase qualquer cavidade pequena e coleta recursos em uma ampla variedade de plantas, o que provavelmente ajuda a explicar seu sucesso.

É a abelha sem ferrão mais criada no Brasil: o manejo é fácil, as operárias são dóceis e o mel tem valor de mercado relativamente alto, por isso muitas famílias obtêm renda com o mel e as colônias. Em 2024 publicamos a primeira montagem do genoma da espécie, um recurso para estudos de comportamento social e evolução, genética de populações e conservação.

*Texto baseado na introdução de Ferrari et al. (2024), onde estão as referências.*

## Data

**Download:** all annotation files are attached to the
[latest release](https://github.com/thiagomaframg/tetragonisca_angustula_genome/releases/latest), and listed on the
[web page](https://thiagomaframg.github.io/tetragonisca_angustula_genome/).

## Publication

> Ferrari RR, Ricardo PC, Dias FC, de Souza Araujo N, Soares DO, Zhou QS, Zhu CD, Coutinho LL, Arias MC, Batista TM
> (2024) The nuclear and mitochondrial genome assemblies of *Tetragonisca angustula* (Apidae: Meliponini), a tiny yet
> remarkable pollinator in the Neotropics. *BMC Genomics* 25: 587.
> [doi:10.1186/s12864-024-10502-z](https://doi.org/10.1186/s12864-024-10502-z)

| NCBI record | Accession |
|---|---|
| Assembly (`jatai_v2`) | [GCA_036937485.2](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_036937485.2/) |
| BioProject | [PRJNA970376](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA970376) |
| BioSample | [SAMN35000760](https://www.ncbi.nlm.nih.gov/biosample/SAMN35000760) |
| WGS | JAWNGG000000000.2 |

**Two gene sets exist for this assembly.** This repository distributes a **reannotation made in 2026 with NCBI
EGAPx**, which is not part of the article. The annotation described in the article (BRAKER3) is the one deposited with
the assembly in GenBank.

## Assembly

| Metric | Value |
|---|---|
| Total length | 284,491,823 bp |
| Scaffolds / contigs | 683 / 791 |
| Scaffold N50 / L50 | 1.02 Mb / 91 |
| Contig N50 | 975 kb |
| GC | 37.5% |
| BUSCO, genome (hymenoptera_odb10), as published | C 97.1% |
| Data | 2.31 Gb PacBio HiFi and 45.70 Gb Illumina |
| Assembler | MaSuRCA 4.1.0, NextPolish, SAMBA, SSPACE |
| Sample | males, Porto Seguro, Bahia, Brazil (isolate ASF017062); HiFi from two females, São Paulo |

## Repeats and masking

**22.09%** of the assembly (62.84 Mb) is masked, in 445,793 elements. This is the masking reported in the article.

| Category | Elements | Mb | % of assembly |
|---|---:|---:|---:|
| Retroelements | 12,616 | 7.92 | 2.78 |
| — LINEs | 8,467 | 5.92 | 2.08 |
| — LTR elements | 4,119 | 2.00 | 0.70 |
| DNA transposons | 48,412 | 12.18 | 4.28 |
| Rolling circles | 921 | 3.08 | 1.08 |
| Unclassified | 152,888 | 28.94 | 10.17 |
| Simple repeats | 196,861 | 8.97 | 3.15 |
| Low complexity | 33,402 | 1.75 | 0.61 |

Method: RepeatModeler 2.0.3 to build a species library, then RepeatMasker 4.1.4 (rmblast 2.11.0). The article cites
versions 2.0.2 and 4.1.2; the versions here are the ones recorded in the run logs. The full table is in
[results/repeats/RepeatMasker.tbl](results/repeats/RepeatMasker.tbl).

EGAPx applies its own masking (WindowMasker, 31.5%) during gene prediction. The masked genomes distributed here come
from RepeatMasker, not from EGAPx.

## Gene annotation (EGAPx)

NCBI EGAPx (taxid 166442) on GCA_036937485.2, with paired-end RNA-seq from larvae, nurses and foragers (nine
libraries), protein alignments with miniprot, Gnomon, tRNAscan-SE and cmsearch. Configuration:
[scripts/annotation/egapx](scripts/annotation/egapx).

| Feature | EGAPx (this repository) | BRAKER3 (article, GenBank) |
|---|---:|---:|
| Protein-coding genes | 10,290 | 11,668 |
| mRNAs | 23,748 | 17,458 |
| Non-coding genes | 1,294 | see below |
| Non-transcribed pseudogenes | 107 | |
| Other genes | 17 | |
| Total genes | 11,708 | |

The article reports 17,459 protein-coding genes. That figure corresponds to **transcripts**: the GenBank record has
11,668 genes and 17,458 mRNAs.

BUSCO 5.8.2 on the EGAPx proteins (longest isoform per gene, hymenoptera_odb12, n = 5,920):
**C 99.1% [S 98.9, D 0.2], F 0.2, M 0.7**.

## Other non-coding RNAs

The article also reports an independent search with Infernal 1.1.5 (Rfam 14.9), with 4,108 ncRNA elements, and
tRNAscan-SE, with 182 tRNAs. Those results are kept here as separate files and are not merged into the EGAPx GFF3.

## Functional annotation

**eggNOG-mapper 2.1.12** (eggNOG 5.0.2, DIAMOND, eukaryote scope), counted on the longest protein of each of the
10,290 protein-coding genes:

| Annotation | Genes | % |
|---|---:|---:|
| Orthologous group | 9,902 | 96.2 |
| — COG category | 9,109 | 88.5 |
| — Pfam domain | 8,891 | 86.4 |
| — KEGG orthologue | 6,360 | 61.8 |
| — GO term | 6,003 | 58.3 |

**InterProScan 6.0.0** (InterPro 111.0: CDD, Gene3D, MobiDB-lite, NCBIfam, PANTHER, Pfam, PIRSF, PIRSR, PRINTS, SFLD,
SMART, SUPERFAMILY, with SignalP 6.0 and Phobius), on the same proteins:

| Annotation | Genes | % |
|---|---:|---:|
| Any InterProScan match | 10,116 | 98.3 |
| InterPro entry | 9,255 | 89.9 |
| Pfam domain | 8,921 | 86.7 |
| GO term | 8,283 | 80.5 |
| Signal peptide (SignalP) | 1,337 | 13.0 |
| Transmembrane helix (Phobius) | 2,761 | 26.8 |

10,194 genes (99.1%) have a result from eggNOG-mapper, InterProScan or both. One row per gene, combining the two, is in
`Tang_EGAPx.functional_by_gene.tsv.gz`.

<!-- functional-charts -->
#### Charts by database

Click a database to open its chart.

<details>
<summary><b>InterPro</b>: 9,255 genes (89.9%)</summary>

![Most frequent InterPro entries](figures/functional/interpro.png)

Top 20 of 12,015 entries.

</details>

<details>
<summary><b>Pfam (InterProScan)</b>: 8,921 genes (86.7%)</summary>

![Most frequent Pfam domains](figures/functional/pfam.png)

Top 20 of 6,445 domains.

</details>

<details>
<summary><b>GO (InterProScan)</b>: 8,283 genes (80.5%)</summary>

![Most frequent GO terms](figures/functional/go.png)

Top 7 per ontology (BP: biological process; MF: molecular function; CC: cellular component). Root and obsolete terms are left out.

</details>

<details>
<summary><b>KEGG KO</b>: 6,360 genes (61.8%)</summary>

![Most frequent KEGG pathways](figures/functional/kegg.png)

Top 20 pathways, global and overview maps excluded. Disease maps appear because KEGG pathways are shared across organisms.

</details>

<details>
<summary><b>eggNOG</b>: 9,902 genes (96.2%)</summary>

![COG categories (eggNOG)](figures/functional/eggnog_cog.png)

9,109 genes have a COG category; a gene may have more than one.

</details>

<details>
<summary><b>SignalP</b>: 1,337 genes (13.0%)</summary>

![Signal peptide length (SignalP 6.0)](figures/functional/signalp.png)

869 of the 1,337 proteins have no transmembrane helix (Phobius).

</details>

<details>
<summary><b>Transmembrane helix (Phobius)</b>: 2,761 genes (26.8%)</summary>

![Number of transmembrane helices (Phobius)](figures/functional/phobius.png)

Genes with at least one predicted helix.

</details>

**[Open the interactive version](https://thiagomaframg.github.io/tetragonisca_angustula_genome/functional_annotation.html)**: click a database in panel (a) and its chart appears in panel (b).
<!-- /functional-charts -->

## Mitogenome

The mitogenome is the one published with the article: GenBank
[OR030859.2](https://www.ncbi.nlm.nih.gov/nuccore/OR030859.2), a circular molecule of **17,410 bp** with 13
protein-coding genes, 22 tRNAs and 2 rRNAs, all on the same strand. Gene table:
[results/mitogenome/genes.tsv](results/mitogenome/genes.tsv).

In the GenBank record, the `rrnL` and `rrnS` notes of the two rRNA features appear to be swapped relative to their
product names (12S is the small subunit, 16S the large one).


![Map of the Tetragonisca angustula mitogenome](figures/article_fig1_mitogenome_map.png)

*Figure 1 of Ferrari et al. (2024): circular map of the mitogenome, with gene directions, Illumina and PacBio HiFi
coverage and GC skew. Photo of the bee inside the figure: Cristiano Menezes.*

![Mitogenome organization in corbiculate bees](figures/article_fig2_mitogenome_organization.png)

*Figure 2 of Ferrari et al. (2024): mitogenome organization of T. angustula compared with other corbiculate bees.
Colours mark blocks of protein-coding genes that keep the same organization after rearrangements.*

## Phylogeny and gene families

![Dated phylogeny and gene family evolution](figures/article_fig3_phylogeny_gene_families.png)

*Figure 3 of Ferrari et al. (2024): dated maximum-likelihood tree of Hymenoptera from single-copy orthologues, with gene
family expansions, contractions and rapid evolution. This analysis belongs to the article and does not use the EGAPx
reannotation.*

Figures 1–3 are reproduced without changes from the article, which is open access under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Release files

Nuclear sequence names are GenBank accessions (`JAWNGG020000001.1` onwards).

| File | Content |
|---|---|
| `Tang_genome.softmasked.fna.gz` | assembly with repeats in lower case |
| `Tang_genome.hardmasked.fna.gz` | assembly with repeats replaced by N |
| `Tang_repeats.RepeatMasker.out.gz` / `.gff.gz` | RepeatMasker output |
| `Tang_repeats.bed.gz` | repeat intervals: name, score, strand, class/family |
| `Tang_repeat_library.RepeatModeler.fa.gz` | species repeat library (not manually curated) |
| `Tang_EGAPx.gff3.gz` / `.gtf.gz` | gene models |
| `Tang_EGAPx.proteins.faa.gz`, `.cds.fna.gz`, `.transcripts.fna.gz` | sequences of all isoforms |
| `Tang_EGAPx.proteins_longest.faa.gz` | longest protein of each protein-coding gene |
| `Tang_EGAPx.functional_by_gene.tsv.gz` | one row per protein-coding gene: eggNOG-mapper and InterProScan |
| `Tang_EGAPx.eggnog.annotations.tsv.gz` | eggNOG-mapper results |
| `Tang_EGAPx.interproscan.tsv.gz` / `.gff3.gz` | InterProScan results |
| `Tang_mitogenome_OR030859.2.gb` / `.fasta` / `.gff3` | mitogenome, as in GenBank |
| `Tang_ncRNA.infernal.tblout.gz` | Infernal hits against Rfam |
| `Tang_tRNA.tRNAscan.gff3.gz` / `.out.gz` | tRNAscan-SE results |

EGAPx identifiers (`egapxtmp_*`) are local, temporary identifiers, not NCBI accessions. They differ from the
`QLX08_*` locus tags of the GenBank annotation.

## Repository layout

```
scripts/     how the files were produced
results/     repeat table, gene counts, ncRNA classes, BUSCO summary, functional counts, mitogenome gene table
figures/     article figures and functional annotation charts
docs/        web page (GitHub Pages)
photos/      photos of the species
```

The scripts are a record of the analyses run on one server, not a packaged pipeline; paths are hard-coded. SignalP and
Phobius require their own licences.

## License

The scripts in `scripts/` are released under the [MIT License](LICENSE). The photos in `photos/` are not covered by it; ask before reusing them. The article figures in `figures/` are
from Ferrari et al. (2024), under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). When using the data, please cite the article
above and state that the gene set is the EGAPx reannotation from this repository.

## Contact

Thiago Mafra Batista ([@thiagomaframg](https://github.com/thiagomaframg))

## More photos

<table>
<tr>
<td align="center" width="33%"><img src="photos/04_workers_at_entrance.jpg" alt="Workers at the nest entrance" width="260"><br>Workers at the nest entrance</td>
<td align="center" width="33%"><img src="photos/05_entrance_tube.jpg" alt="Workers in and around the entrance tube" width="260"><br>Workers in and around the entrance tube</td>
<td align="center" width="33%"><img src="photos/06_worker_side_view.jpg" alt="Worker on the side of the entrance tube" width="260"><br>Worker on the side of the entrance tube</td>
</tr>
</table>

Photos used with the photographer’s permission; the photographer’s name will be added. They are not covered by the licenses of this repository.
