# jaskula_vgll3
Code and scripts for manuscript on LTR retrotransposon upstream of vgll3
DOI: 


This repository contains scripts used for:

1. Copy-number threshold optimisation.
2. Insertion genotype assignment.
3. Random forest validation analyses.

Primary sequence resources, graph-derived vcf, copy-number estimates and genotype datasets are archived under Zenodo DOI 10.5281/zenodo.24202503

Long-read haplotypes were assembled from haplotagged ONT reads using PEPPER and Flye as described in the manuscript. LD statistics were calculated using PLINK v1.9.

CN_exclusion_threshold_selection.R
Identifies homozygous and heterozygous CN intervals by maximizing Hardy-Weinberg equilibrium. Produces thresholds used for genotype assignment.

random_forest_calculation.R
Performs random forest classification of insertion alleles using graph-derived variants.

GeneToCN input preparation uses manually derived left and right junction diagnostic kmers supplied in Supplementary Table S5.
