execute if items entity @s armor.chest elytra[minecraft:glider] run scoreboard players set @s generic_a 3
execute if items entity @s weapon.offhand elytra[minecraft:glider] run scoreboard players set @s generic_a 2
execute if items entity @s weapon.mainhand elytra[minecraft:glider] run scoreboard players set @s generic_a 1
execute if score @s generic_a matches 1 run function sparrow:modify/unmodify {slot:weapon.mainhand}
execute if score @s generic_a matches 2 run function sparrow:modify/unmodify {slot:weapon.offhand}
execute if score @s generic_a matches 3 run function sparrow:modify/unmodify {slot:armor.chest}