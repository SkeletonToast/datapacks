kill @e[type=item_display,tag=ssl.swap_hands]
summon item_display ~ ~ ~ {Tags:["ssl.swap_hands"]}
# data modify storage ss_lib:swap_hands mainhand set from entity @s SelectedItem
item replace entity @n[type=item_display,tag=ssl.swap_hands] container.0 from entity @s weapon.mainhand
item replace entity @s weapon.mainhand from entity @s weapon.offhand
item replace entity @s weapon.offhand from entity @n[type=item_display,tag=ssl.swap_hands] container.0
kill @n[type=item_display,tag=ssl.swap_hands]