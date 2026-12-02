#!/bin/bash
# demo_bisect.sh MANIFEST GOODHASH SECONDS : binary-search a manifest for the function that makes the
# attract demo miss the original's stable frame GOODHASH (2 DOSBox runs at a time). r15.
cd /workspace/stronghold_ks
cp "$1" build/bis_cur.txt; H=$2; S=${3:-70}
while [ $(wc -l < build/bis_cur.txt) -gt 1 ]; do
  n=$(wc -l < build/bis_cur.txt); h=$((n/2))
  head -n $h build/bis_cur.txt > build/bis_a.txt; tail -n +$((h+1)) build/bis_cur.txt > build/bis_b.txt
  tools/demo_quick.sh build/bis_a.txt bisa 71 $S >/dev/null & tools/demo_quick.sh build/bis_b.txt bisb 72 $S >/dev/null; wait
  ga=$(grep -c $H runs/q_bisa.seq); gb=$(grep -c $H runs/q_bisb.seq)
  echo "n=$n a_good=$ga b_good=$gb"
  if [ $ga = 0 ] && [ $gb != 0 ]; then cp build/bis_a.txt build/bis_cur.txt
  elif [ $gb = 0 ] && [ $ga != 0 ]; then cp build/bis_b.txt build/bis_cur.txt
  else echo "ambiguous (both $ga/$gb)"; break; fi
done
echo "RESULT: $(cat build/bis_cur.txt | cut -d' ' -f1 | tr '\n' ' ')"
