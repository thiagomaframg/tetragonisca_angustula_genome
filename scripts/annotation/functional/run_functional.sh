#!/usr/bin/env bash
# Functional annotation of the EGAPx gene set of Tetragonisca angustula
set -euo pipefail
W=/home/thiagomafra/projetos/asf/jatai/anotacao/funcional_egapx
cd "$W"
E=/home/thiagomafra/projetos/asf/jatai/anotacao/egapx/out_jatai_egapx_rnaseq
EGGDB=/home/thiagomafra/projetos/data/TRINOTATE_DATA_DIR/EGGNOG_DATA_DIR
SIGNALP=/home/thiagomafra/projetos/asf/seminigra/80_anotacao/funcional/licensed_apps/signalp6_fast_patched
CACHE=/home/thiagomafra/projetos/asf/capixaba/anotacao/egapx/out_Mcapixaba_final_egapx_rnaseq/functional_annotation/apptainer_cache
export NXF_APPTAINER_CACHEDIR=$CACHE JAVA_TOOL_OPTIONS="-Duser.language=en -Duser.country=US" LC_ALL=C

# eggNOG-mapper (all isoforms)
mkdir -p eggnog tmp_eggnog
if [ ! -f eggnog/.done ]; then
  nice -n 10 emapper.py -m diamond -i "$E/complete.proteins.faa" --itype proteins --data_dir "$EGGDB" \
    --tax_scope eukaryota --tax_scope_mode inner_narrowest --target_orthologs all --go_evidence non-electronic \
    --report_orthologs --cpu 16 --output_dir eggnog --temp_dir tmp_eggnog -o Tang_EGAPx_eggnog --override
  touch eggnog/.done
fi

# InterProScan 6 (longest protein per gene)
cat > nextflow.config <<EOT
process {
    executor = 'local'
    cpus = 1
    memory = '6.GB'
    beforeScript = '''
        export PATH=/usr/local/bin:/usr/bin:/bin:/home/thiagomafra/bin/ips_python_shim:\$PATH
    '''
}
executor { queueSize = 24; cpus = 24; memory = '144.GB' }
apptainer {
    enabled = true
    autoMounts = true
    cacheDir = '$CACHE'
    runOptions = '--bind /home/thiagomafra:/home/thiagomafra --bind /data:/data --bind /opt/apps:/opt/apps'
}
EOT
cat > licensed_apps.conf <<EOT
params {
    appsConfig {
        signalp_euk {
            name = "SignalP-Euk"
            organism = "eukarya"
            dir = "$SIGNALP"
            mode = "fast"
            has_data = false
            use_gpu = false
        }
        phobius {
            name = "Phobius"
            dir = "/opt/apps/interproscan-5.70-102.0/bin/phobius/1.01"
            has_data = false
        }
    }
}
EOT
nice -n 10 nextflow run ebi-pf-team/interproscan6 -r 6.0.0 -profile apptainer \
  -c nextflow.config -c licensed_apps.conf -work-dir work_ips -resume \
  --input jatai_proteins_longest.faa --outdir interproscan6 \
  --datadir /home/thiagomafra/projetos/interproscan6_test/data --formats TSV,GFF3 \
  --applications CDD,Gene3D,MobiDB-lite,NCBIfam,PANTHER,Pfam,PIRSF,PIRSR,PRINTS,SFLD,SMART,SUPERFAMILY,signalp_euk,phobius \
  --interpro 111.0 --goterms --pathways --no-matches-api
echo DONE
