execute store result score @s generic_a run data get entity @s equipment.chest.components."minecraft:enchantments"."minecraft:unbreaking"
execute store result storage sparrow:division left int 1 run scoreboard players get @s generic_a
scoreboard players add @s generic_a 1
execute store result storage sparrow:division right int 1 run scoreboard players get @s generic_a

$execute unless predicate sparrow:unbreaking run function sparrow:durability/reduce {value:$(value)}
# function sparrow:durability/reduce