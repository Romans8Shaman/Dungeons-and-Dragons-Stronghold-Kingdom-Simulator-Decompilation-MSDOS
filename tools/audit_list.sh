#!/bin/bash
# audit_list.sh LISTFILE [TRIALS] : like reverify.sh, but only for the names in LISTFILE (r16t).
# Extra difftest options via DIFFTEST_EXTRA (e.g. --ptr-hi, --deep). One JSON line each.
cd /workspace/stronghold_ks
L=$1; T=${2:-400}
eval "$(sed -n '/^one() {/,/^}/p' tools/reverify.sh)"
export -f one
cat $L | xargs -P ${P:-8} -I{} bash -c "one {} $T"
