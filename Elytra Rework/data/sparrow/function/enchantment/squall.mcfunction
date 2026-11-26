execute store result score @s generic_a run data get entity @s equipment.chest.components."minecraft:enchantments"."sparrow:squall".levels
function sparrow:movement/reduce_dash_cooldown
execute as @s[scores={generic_a=2..}] run function sparrow:movement/reduce_dash_cooldown
execute as @s[scores={generic_a=3..}] run function sparrow:movement/reduce_dash_cooldown