# execute  @a[scores={talisman.active_talismans.0=1..}] run function talisman:talismans/_main {bank:0}
# execute as @a[scores={talisman.active_talismans.1=1..}] run function talisman:talismans/_main {bank:1}
function run:recur_macro {function:"talisman:talismans/_main",r:2}

execute as SkeletonToast run function talisman:talismans/bank_1/_id_27