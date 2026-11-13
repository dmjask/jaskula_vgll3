#!/bin/bash


module load singularity

SCRIPTS=/dir/of/executable
fasta='/data/regions.txt'
ref=ref
outname=vgll3_TE_242
regions=regions.txt


singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif toil clean /data/jobstore

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif cactus-minigraph \
/data/jobstore $fasta /data/test.gfa --reference $ref --workDir /data --disableCaching --mapCores 15

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif toil clean /data/jobstore

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif cactus-graphmap \
/data/jobstore $fasta /data/test.gfa /data/test.paf --reference $ref \
--outputFasta /data/test.sv.gfa.fa.gz --mapCores 15 --workDir /data/

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif toil clean /data/jobstore

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif cactus-align \
/data/jobstore /data/$regions /data/test.paf /data/test.hal --pangenome --outVG \
--reference $ref --workDir /data

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif toil clean /data/jobstore

singularity exec --contain --bind $(pwd):/data $SCRIPTS/cactus_v2.4.2.sif cactus-graphmap-join \
/data/jobstore --vg /data/test.vg --outDir /data --outName $outname --reference $ref \
--vcf --workDir /data
