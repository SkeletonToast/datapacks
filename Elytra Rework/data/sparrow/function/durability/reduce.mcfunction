execute store result score @s sparrow.durability run data get entity @s equipment.chest.components."minecraft:max_damage"
execute unless score @s sparrow.durability matches 1.. run scoreboard players set @s sparrow.durability 432

execute store result score @s generic_b run data get entity @s equipment.chest.components."minecraft:damage"
scoreboard players set @s[scores={generic_b=0}] generic_b 1
scoreboard players operation @s sparrow.durability -= @s generic_b

execute if score @s sparrow.durability matches ..0 run return fail
execute if entity @s[gamemode=creative] run return fail

execute store result storage sparrow:item max_damage int 1 run scoreboard players get @s sparrow.durability
$execute if score @s generic_b matches 1.. run item modify entity @s armor.chest {type:"minecraft:set_damage",damage:{type:"minecraft:div",left:-$(value),right:{type:"minecraft:storage",storage:"sparrow:item",path:"max_damage"}},add:1b}