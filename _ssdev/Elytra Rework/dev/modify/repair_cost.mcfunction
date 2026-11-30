scoreboard players set @s generic_a 0
execute store result score @s generic_a run data get entity @s equipment.chest.components.minecraft:repair_cost
# execute if score @s generic_a matches 21.. run item modify entity @s armor.chest sparrow:repair_cost