# Mouse Dihybrid Inheritance: Coat and Eye Color

This standalone NetLogo model explores two independently assorting traits: coat color (`A` dark dominant, `a` light recessive) and eye color (`R` red dominant, `r` non-red recessive). Red-eyed mice use a mouse shape with a visibly red eye; non-red-eyed mice retain the black-eye shape. Eye color is an illustrative single-gene teaching simplification, not a claim about actual mouse eye-color genetics.

Choose coat color (`dark` or `light`) and eye color (`red` or `non-red`) for each parent. A recessive phenotype sets `aa` or `rr`; a dominant phenotype is randomly assigned its homozygous or heterozygous genotype (`AA`/`Aa` or `RR`/`Rr`). Parent labels show the resulting genotypes. Set offspring and trial counts to investigate the cross. The four monitors show phenotype counts; the plot shows cumulative phenotype proportions after every trial. When both parents are `AaRr`, large samples should approach 9:3:3:1.

The genes assort independently; linkage and other inheritance patterns are not modeled.

The live ratio is shown at the bottom of the model view in this order: dark/red : dark/non-red : light/red : light/non-red.
