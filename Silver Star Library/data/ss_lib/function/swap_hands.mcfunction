kill @e[type=item_display,tag=ssl.swap_hands]
function ss_lib:fetch/item_selected {s:"@s"}
execute if score @s ItemSelected matches 0 run return fail
execute if score @s ItemOffhand matches 0 run return fail
execute at @s summon item_display run tag @s add ssl.swap_hands
execute at @s run item replace entity @n[type=item_display,tag=ssl.swap_hands] container.0 from entity @s weapon.mainhand
item replace entity @s weapon.mainhand from entity @s weapon.offhand
execute at @s run item replace entity @s weapon.offhand from entity @n[type=item_display,tag=ssl.swap_hands] container.0
execute at @s run kill @n[type=item_display,tag=ssl.swap_hands]
return 1