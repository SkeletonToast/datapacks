execute as @a if score @s InWater matches -1 at @s if block ~ ~ ~ minecraft:water run scoreboard players set @s InWater 1
execute as @a if score @s InWater matches -1 at @s if block ~ ~1 ~ minecraft:water run scoreboard players set @s InWater 1
execute as @a if score @s InWater matches -1 at @s if block ~ ~ ~ minecraft:water_cauldron run scoreboard players set @s InWater 1
execute as @a if score @s InWater matches -1..1 at @s anchored eyes if block ^ ^ ^ minecraft:water run scoreboard players set @s InWater 2
execute as @a run scoreboard players set @s[scores={InWater=-1},predicate=sparrow:waterlogged_block_check_bottom] InWater 1
execute as @a if score @s InWater matches 1 on vehicle if entity @s[type=#minecraft:boat] on passengers run scoreboard players set @s InWater 0
execute as @a run scoreboard players set @s[scores={InWater=1},predicate=sparrow:is/swimming] InWater 2
execute as @a if score @s InWater matches -1 run scoreboard players set @s InWater 0