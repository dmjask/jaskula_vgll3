# jaskula_vgll3
Code and scripts for vgll3 manuscript


This repository contains scripts used for:

1. Copy-number threshold optimisation.
2. Insertion genotype assignment.
3. Random forest validation analyses.

Primary sequence resources, graph files, copy-number estimates and genotype datasets are archived under Zenodo DOI XXXX.

Long-read haplotypes were assembled from haplotagged ONT reads using PEPPER and Flye as described in the manuscript. GeneToCN was executed using diagnostic junction kmers supplied in diagnostic_kmers.fa. LD statistics were calculated using PLINK v1.9.




CN_exclusion_threshold_selection.R
Identifies homozygous and heterozygous CN intervals by maximizing Hardy-Weinberg equilibrium. Produces thresholds used for genotype assignment.

random_forest_calculation.R
Performs random forest classification of insertion alleles using graph-derived variants.

GeneToCN input preparation uses manually derived left and right junction diagnostic kmers supplied in Supplementary Table S5.
