#!/usr/bin/env bash
set -euo pipefail

###############################################################################
# EGAPx annotation for Jatai / Tetragonisca angustula
# Input: genome + local RNA-seq short reads
# TaxID: 166442
# BUSCO: enabled inside EGAPx using external conda BUSCO environment
# Cache: reusing EGAPx local_cache from M. capixaba
###############################################################################

PROJECT_DIR="/home/thiagomafra/projetos/asf/jatai/anotacao"
RUN_NAME="jatai_egapx_rnaseq"

TAXID=166442
THREADS=64

###############################################################################
# Ajuste manual aqui se necessário
#
# Se a detecção automática escolher o FASTA ou os reads errados,
# defina GENOME e READ_SEARCH_ROOTS manualmente.
###############################################################################

GENOME="/home/thiagomafra/projetos/asf/jatai/ncbi_dataset/data/GCA_036937485.2/GCA_036937485.2_jatai_v2_genomic.fna"

###############################################################################
# EGAPx / BUSCO / cache
###############################################################################

EGAPX_DIR="/home/thiagomafra/bin/egapx"
EGAPX_VENV="${EGAPX_DIR}/venv"
EGAPX="${EGAPX_DIR}/ui/egapx.py"
EGAPX_PYTHON="${EGAPX_VENV}/bin/python"

BUSCO_ENV="/home/thiagomafra/bin/anaconda3/envs/busco"

BASE="${PROJECT_DIR}/egapx"
WORKDIR="${BASE}/work_${RUN_NAME}"
OUTDIR="${BASE}/out_${RUN_NAME}"

# Reutilizando o cache já baixado para M. capixaba
LOCAL_CACHE="/home/thiagomafra/projetos/asf/capixaba/anotacao/egapx/local_cache"

LOGDIR="${BASE}/logs"
READLIST="${BASE}/${RUN_NAME}_short_reads.txt"
INPUT_YAML="${BASE}/${RUN_NAME}.yaml"

mkdir -p "${BASE}" "${WORKDIR}" "${OUTDIR}" "${LOGDIR}"

cd "${PROJECT_DIR}"

###############################################################################
# Ambiente
#
# Estratégia:
# - EGAPx é chamado explicitamente com o Python do venv.
# - BUSCO fica primeiro no PATH para que o comando busco use o ambiente conda.
###############################################################################

if [[ ! -x "${EGAPX_PYTHON}" ]]; then
    echo "[ERRO] Python do EGAPx não encontrado:"
    echo "       ${EGAPX_PYTHON}"
    exit 1
fi

if [[ ! -s "${EGAPX}" ]]; then
    echo "[ERRO] EGAPx não encontrado:"
    echo "       ${EGAPX}"
    exit 1
fi

if [[ ! -x "${BUSCO_ENV}/bin/busco" ]]; then
    echo "[ERRO] BUSCO não encontrado:"
    echo "       ${BUSCO_ENV}/bin/busco"
    exit 1
fi

export PATH="${BUSCO_ENV}/bin:${EGAPX_VENV}/bin:/home/thiagomafra/bin:/usr/local/bin:/usr/bin:/bin"
hash -r

###############################################################################
# Detectar genoma FASTA
###############################################################################

if [[ -z "${GENOME}" ]]; then
    GENOME=$(find "${PROJECT_DIR}" /home/thiagomafra/projetos/asf/jatai -maxdepth 6 -type f \
        \( -name "*.fa" -o -name "*.fasta" -o -name "*.fna" -o -name "*.fa.gz" -o -name "*.fasta.gz" -o -name "*.fna.gz" \) \
        ! -iname "*mito*" ! -iname "*mt*" ! -iname "*cds*" ! -iname "*protein*" ! -iname "*.faa" \
        | sort \
        | head -n 1 || true)
fi

if [[ -z "${GENOME}" || ! -s "${GENOME}" ]]; then
    echo "[ERRO] Não encontrei o FASTA do genoma automaticamente."
    echo "       Defina manualmente a variável GENOME no topo do script."
    echo
    echo "FASTAs encontrados em ${PROJECT_DIR}:"
    find "${PROJECT_DIR}" -maxdepth 5 -type f \
        \( -name "*.fa" -o -name "*.fasta" -o -name "*.fna" -o -name "*.fa.gz" -o -name "*.fasta.gz" -o -name "*.fna.gz" \) \
        2>/dev/null | sort || true
    exit 1
fi

###############################################################################
# RNA-seq local e readlist EGAPx
###############################################################################

: > "${READLIST}"

echo "============================================================"
echo "Gerando readlist EGAPx com RNA-seq local"
echo "============================================================"

add_pair () {
    local sample="$1"
    local r1="$2"
    local r2="$3"

    if [[ ! -s "${r1}" ]]; then
        echo "[ERRO] R1 não encontrado ou vazio: ${r1}"
        exit 1
    fi

    if [[ ! -s "${r2}" ]]; then
        echo "[ERRO] R2 não encontrado ou vazio: ${r2}"
        exit 1
    fi

    echo -e "${sample}\t${r1}" >> "${READLIST}"
    echo -e "${sample}\t${r2}" >> "${READLIST}"
}

RNA_ROOT="/data/reads/asf/jatai/usp/rnaseq"

# Larvas
add_pair "jatai_larva_1L" "${RNA_ROOT}/A_larvas/1L_cleaned_PE1.fastq"  "${RNA_ROOT}/A_larvas/1L_cleaned_PE2.fastq"
add_pair "jatai_larva_2L" "${RNA_ROOT}/A_larvas/2L_cleaned_PE1.fastq"  "${RNA_ROOT}/A_larvas/2L_cleaned_PE2.fastq"
add_pair "jatai_larva_3L" "${RNA_ROOT}/A_larvas/3L_cleaned2_PE1.fastq" "${RNA_ROOT}/A_larvas/3L_cleaned2_PE2.fastq"

# Nutrizes
add_pair "jatai_nurse_SRR11440494" "${RNA_ROOT}/B_nutrizes/SRR11440494_1.fastq" "${RNA_ROOT}/B_nutrizes/SRR11440494_2.fastq"
add_pair "jatai_nurse_SRR11440495" "${RNA_ROOT}/B_nutrizes/SRR11440495_1.fastq" "${RNA_ROOT}/B_nutrizes/SRR11440495_2.fastq"
add_pair "jatai_nurse_SRR11440496" "${RNA_ROOT}/B_nutrizes/SRR11440496_1.fastq" "${RNA_ROOT}/B_nutrizes/SRR11440496_2.fastq"

# Forrageiras
add_pair "jatai_forager_SRR11426431" "${RNA_ROOT}/C_forrageiras/SRR11426431_1.fastq" "${RNA_ROOT}/C_forrageiras/SRR11426431_2.fastq"
add_pair "jatai_forager_SRR11426432" "${RNA_ROOT}/C_forrageiras/SRR11426432_1.fastq" "${RNA_ROOT}/C_forrageiras/SRR11426432_2.fastq"
add_pair "jatai_forager_SRR11426433" "${RNA_ROOT}/C_forrageiras/SRR11426433_1.fastq" "${RNA_ROOT}/C_forrageiras/SRR11426433_2.fastq"

echo "[INFO] Readlist EGAPx:"
column -t "${READLIST}" || cat "${READLIST}"

echo
echo "[INFO] Número de arquivos FASTQ no readlist:"
wc -l "${READLIST}"
echo

###############################################################################
# Relatório inicial
###############################################################################

echo
echo "============================================================"
echo "EGAPx - Jatai / Tetragonisca angustula"
echo "Data: $(date)"
echo "Host: $(hostname)"
echo "Usuário: $(whoami)"
echo "============================================================"
echo
echo "Project dir:   ${PROJECT_DIR}"
echo "Genome:        ${GENOME}"
echo "TaxID:         ${TAXID}"
echo "EGAPx:         ${EGAPX}"
echo "EGAPx Python:  ${EGAPX_PYTHON}"
echo "BUSCO env:     ${BUSCO_ENV}"
echo "Base:          ${BASE}"
echo "Workdir:       ${WORKDIR}"
echo "Outdir:        ${OUTDIR}"
echo "Local cache:   ${LOCAL_CACHE}"
echo "Readlist:      ${READLIST}"
echo

###############################################################################
# Checagens básicas
###############################################################################

if [[ ! -d "${LOCAL_CACHE}" ]]; then
    echo "[ERRO] Cache EGAPx não encontrado:"
    echo "       ${LOCAL_CACHE}"
    exit 1
fi

if [[ ! -s "${LOCAL_CACHE}/current_1.mft" ]]; then
    echo "[ERRO] Manifesto do cache EGAPx não encontrado:"
    echo "       ${LOCAL_CACHE}/current_1.mft"
    exit 1
fi

if ! command -v nextflow >/dev/null 2>&1; then
    echo "[ERRO] nextflow não encontrado no PATH."
    exit 1
fi

if ! command -v apptainer >/dev/null 2>&1 && ! command -v singularity >/dev/null 2>&1; then
    echo "[ERRO] apptainer/singularity não encontrado no PATH."
    exit 1
fi

if ! command -v busco >/dev/null 2>&1; then
    echo "[ERRO] busco não encontrado no PATH."
    exit 1
fi

echo "[INFO] Python padrão no PATH:"
which python
python --version || true
echo

echo "[INFO] Python do EGAPx:"
"${EGAPX_PYTHON}" --version
"${EGAPX_PYTHON}" -c "import yaml; print('yaml ok no Python do EGAPx')"
echo

echo "[INFO] BUSCO:"
which busco
busco --version || true
echo

echo "[INFO] Nextflow:"
which nextflow
nextflow -version | head -n 1 || true
echo

echo "[INFO] Apptainer/Singularity:"
command -v apptainer || true
command -v singularity || true
echo

echo "[INFO] Genoma:"
ls -lh "${GENOME}"
echo

echo "[INFO] Número de sequências no genoma:"
if [[ "${GENOME}" == *.gz ]]; then
    zgrep -c "^>" "${GENOME}"
else
    grep -c "^>" "${GENOME}"
fi
echo

echo "[INFO] Readlist EGAPx:"
column -t "${READLIST}" || cat "${READLIST}"
echo

echo "[INFO] Número de arquivos FASTQ no readlist:"
wc -l "${READLIST}"
echo

echo "[INFO] Cache EGAPx:"
ls -lh "${LOCAL_CACHE}/current_1.mft"
echo

###############################################################################
# YAML do EGAPx
###############################################################################

cat > "${INPUT_YAML}" <<EOF
genome: ${GENOME}
taxid: ${TAXID}
short_reads: ${READLIST}
busco_lineage: hymenoptera_odb12
trnascan:
  enabled: true
cmsearch:
  enabled: true
protein_aligner_name: miniprot
proteins_best_n_orgs: 10
EOF

echo "============================================================"
echo "YAML gerado:"
echo "============================================================"
cat "${INPUT_YAML}"
echo

###############################################################################
# Execução EGAPx
###############################################################################

echo "============================================================"
echo "Iniciando EGAPx"
echo "============================================================"

"${EGAPX_PYTHON}" "${EGAPX}" "${INPUT_YAML}" \
    -e singularity \
    -w "${WORKDIR}" \
    -o "${OUTDIR}" \
    -lc "${LOCAL_CACHE}" \
    2>&1 | tee "${LOGDIR}/${RUN_NAME}_egapx.$(date +%Y%m%d_%H%M%S).log"

echo
echo "============================================================"
echo "EGAPx finalizado"
echo "Saída:"
echo "${OUTDIR}"
echo "============================================================"
echo

echo "Arquivos principais esperados:"
echo "${OUTDIR}/complete.genomic.gff"
echo "${OUTDIR}/complete.genomic.gtf"
echo "${OUTDIR}/complete.proteins.faa"
echo "${OUTDIR}/complete.cds.fna"
echo "${OUTDIR}/complete.transcripts.fna"
echo "${OUTDIR}/complete.genomic.fna"
echo "${OUTDIR}/stats"
echo "${OUTDIR}/busco"
echo "${OUTDIR}/validated"
