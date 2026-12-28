# Mouse Dihybrid Inheritance: Parent and Eye Colour

This standalone NetLogo model explores two independently assorting traits: parent colour (`A` dark dominant, `a` light recessive) and eye colour (`R` red dominant, `r` non-red recessive). Red-eyed mice use a mouse shape with a visibly red eye; non-red-eyed mice retain the black-eye shape. Eye colour is an illustrative single-gene teaching simplification, not a claim about actual mouse eye-colour genetics.

Choose **Colour of male parent** (`dark` or `light`) and **Eye colour of male parent** (`red` or `non-red`), then make the same two choices for the female parent. A recessive phenotype sets `aa` or `rr`; a dominant phenotype is randomly assigned its homozygous or heterozygous genotype (`AA`/`Aa` or `RR`/`Rr`). Parent labels show the resulting genotypes. Set offspring and trial counts to investigate the cross. The four monitors show phenotype counts; the plot shows cumulative phenotype proportions after every trial. When both parents are `AaRr`, large samples should approach 9:3:3:1.

The genes assort independently; linkage and other inheritance patterns are not modeled.

The live ratio is shown at the bottom of the model view in this order: dark/red : dark/non-red : light/red : light/non-red.

During **Run an Experiment**, the progress display shows the current trial, a progress bar, and elapsed time. It changes to the total time when the run completes.
