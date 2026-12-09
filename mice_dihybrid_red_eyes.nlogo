breed [mice mouse]
mice-own [coat-genotype eye-genotype generation]
globals [parent1 parent2 trial-number experiment-done?
  dark-red-count dark-non-red-count light-red-count light-non-red-count]

to setup
  clear-all
  clear-all-plots
  set trial-number 0
  set experiment-done? false
  set dark-red-count 0
  set dark-non-red-count 0
  set light-red-count 0
  set light-non-red-count 0
  make-parent1
  make-parent2
  ask mice [display-traits]
  ask patch -7 13 [set plabel [genotype-label] of parent1]
  ask patch 7 13 [set plabel [genotype-label] of parent2]
  reset-ticks
end

to make-parent1
  create-mice 1 [
    set shape "mouse" set size 5 set label "male" setxy -7 10
    set parent1 self
    set-parent-genotypes genotype-of-male-parent
  ]
end

to make-parent2
  create-mice 1 [
    set shape "mouse" set size 5 set label "female" setxy 7 10
    set parent2 self
    set-parent-genotypes genotype-of-female-parent
  ]
end

to set-parent-genotypes [selection]
  ifelse selection = "Random"
    [set coat-genotype one-of ["AA" "Aa" "aa"]
     set eye-genotype one-of ["RR" "Rr" "rr"]]
    [set coat-genotype substring selection 0 2
     set eye-genotype substring selection 2 4]
end

to-report genotype-label
  report (word coat-genotype eye-genotype)
end

to display-traits
  set color ifelse-value (member? "A" coat-genotype) [4] [9]
  set label (word (ifelse-value (member? "R" eye-genotype) ["red"] ["non-red"]))
end

to-report random-gamete [coat eye]
  report (word item (random 2) (list item 0 coat item 1 coat)
               item (random 2) (list item 0 eye item 1 eye))
end

to make-F1-generation
  if not (is-turtle? parent1 and is-turtle? parent2) [user-message "Press setup first." stop]
  repeat number-of-offspring [
    create-mice 1 [
      let paternal random-gamete [coat-genotype] of parent1 [eye-genotype] of parent1
      let maternal random-gamete [coat-genotype] of parent2 [eye-genotype] of parent2
      set coat-genotype (word item 0 paternal item 0 maternal)
      set eye-genotype (word item 1 paternal item 1 maternal)
      set generation "F1" set shape "mouse" set size 3
      setxy random-xcor (random 16 - 14)
      display-traits
      ifelse member? "A" coat-genotype
        [ifelse member? "R" eye-genotype [set dark-red-count dark-red-count + 1][set dark-non-red-count dark-non-red-count + 1]]
        [ifelse member? "R" eye-genotype [set light-red-count light-red-count + 1][set light-non-red-count light-non-red-count + 1]]
    ]
  ]
  tick
end

to run-an-experiment
  if not (is-turtle? parent1 and is-turtle? parent2) [user-message "Press setup first." stop]
  if experiment-done? [user-message "Experiment complete. Press setup to start again." stop]
  repeat number-of-trials [
    set trial-number trial-number + 1
    make-F1-generation
    set-current-plot "Cumulative phenotype proportions"
    set-current-plot-pen "dark red" plotxy trial-number safe-share dark-red-count
    set-current-plot-pen "dark non-red" plotxy trial-number safe-share dark-non-red-count
    set-current-plot-pen "light red" plotxy trial-number safe-share light-red-count
    set-current-plot-pen "light non-red" plotxy trial-number safe-share light-non-red-count
    if trial-number < number-of-trials [wait 0.1 ask mice with [generation = "F1"] [die]]
  ]
  set experiment-done? true
end

to-report total-offspring
  report dark-red-count + dark-non-red-count + light-red-count + light-non-red-count
end

to-report dark-red-share
  ifelse total-offspring > 0 [report dark-red-count / total-offspring] [report 0]
end

to-report dark-non-red-share
  ifelse total-offspring > 0 [report dark-non-red-count / total-offspring] [report 0]
end

to-report light-red-share
  ifelse total-offspring > 0 [report light-red-count / total-offspring] [report 0]
end

to-report light-non-red-share
  ifelse total-offspring > 0 [report light-non-red-count / total-offspring] [report 0]
end

to-report safe-share [n]
  ifelse (dark-red-count + dark-non-red-count + light-red-count + light-non-red-count) > 0
    [report n / (dark-red-count + dark-non-red-count + light-red-count + light-non-red-count)]
    [report 0]
end

@#$#@#$#@
GRAPHICS-WINDOW
195
10
568
384
-1
-1
11.061
1
10
1
1
1
0
0
0
1
-16
16
-16
16
0
0
1
ticks
30.0

BUTTON
15
10
175
44
setup
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

CHOOSER
15
55
175
100
genotype-of-male-parent
genotype-of-male-parent
"Random" "AARR" "AARr" "AArr" "AaRR" "AaRr" "Aarr" "aaRR" "aaRr" "aarr"
0

CHOOSER
15
105
175
150
genotype-of-female-parent
genotype-of-female-parent
"Random" "AARR" "AARr" "AArr" "AaRR" "AaRr" "Aarr" "aaRR" "aaRr" "aarr"
0

SLIDER
15
160
175
193
number-of-offspring
number-of-offspring
0
10
8.0
1
1
NIL
HORIZONTAL

SLIDER
15
200
175
233
number-of-trials
number-of-trials
1
1000
100.0
10
1
NIL
HORIZONTAL

BUTTON
15
240
175
274
run-an-experiment
run-an-experiment
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
585
10
750
45
NIL
dark-red-count
17
1
11

MONITOR
585
50
750
85
NIL
dark-non-red-count
17
1
11

MONITOR
585
90
750
125
NIL
light-red-count
17
1
11

MONITOR
585
130
750
165
NIL
light-non-red-count
17
1
11

PLOT
195
400
750
760
Cumulative phenotype proportions
Completed trial
Cumulative proportion
0.0
100.0
0.0
1.0
true
false
"" ""
PENS
"dark red" 1.0 0 -2674135 true "" ""
"dark non-red" 1.0 0 -7500403 true "" ""
"light red" 1.0 0 -1184463 true "" ""
"light non-red" 1.0 0 -16777216 true "" ""

GRAPHICS-WINDOW
195
10
568
384
-1
-1
11.061
1
10
1
1
1
0
0
0
1
-16
16
-16
16
0
0
1
ticks
30.0

BUTTON
15
10
175
44
setup
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

CHOOSER
15
55
175
100
genotype-of-male-parent
genotype-of-male-parent
"Random" "AARR" "AARr" "AArr" "AaRR" "AaRr" "Aarr" "aaRR" "aaRr" "aarr"
0

CHOOSER
15
105
175
150
genotype-of-female-parent
genotype-of-female-parent
"Random" "AARR" "AARr" "AArr" "AaRR" "AaRr" "Aarr" "aaRR" "aaRr" "aarr"
0

SLIDER
15
160
175
193
number-of-offspring
number-of-offspring
0
10
8.0
1
1
NIL
HORIZONTAL

SLIDER
15
200
175
233
number-of-trials
number-of-trials
1
1000
100.0
10
1
NIL
HORIZONTAL

BUTTON
15
240
175
274
run-an-experiment
run-an-experiment
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
585
10
750
45
NIL
dark-red-count
17
1
11

MONITOR
585
50
750
85
NIL
dark-non-red-count
17
1
11

MONITOR
585
90
750
125
NIL
light-red-count
17
1
11

MONITOR
585
130
750
165
NIL
light-non-red-count
17
1
11

PLOT
195
400
750
760
Cumulative phenotype proportions
Completed trial
Cumulative proportion
0.0
100.0
0.0
1.0
true
false
"" ""
PENS
"dark red" 1.0 0 -2674135 true "" ""
"dark non-red" 1.0 0 -7500403 true "" ""
"light red" 1.0 0 -1184463 true "" ""
"light non-red" 1.0 0 -16777216 true "" ""
TEXTBOX
585
180
750
210
PHENOTYPE PROPORTIONS (EACH CLASS IS ITS SHARE OF ALL OFFSPRING)
11
0.0
1

MONITOR
585
215
750
250
Dark red
dark-red-share
2
1
11

MONITOR
585
255
750
290
Dark non-red
dark-non-red-share
2
1
11

MONITOR
585
295
750
330
Light red
light-red-share
2
1
11

MONITOR
585
335
750
370
Light non-red
light-non-red-share
2
1
11
@#$#@#$#@
