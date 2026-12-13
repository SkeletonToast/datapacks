# duelist twin gloves

# execute unless score @s DamageDealt matches 1.. run return fail
# function ss_lib:fetch/item_selected {s:"@s"}

execute if entity @s[tag=talisman.1.27.swap] run function ss_lib:swap_hands
tag @s remove talisman.1.27.swap
tag @s[scores={DamageDealt=1..}] add talisman.1.27.swap