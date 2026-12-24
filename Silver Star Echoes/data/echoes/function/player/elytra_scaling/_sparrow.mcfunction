execute if score $sse.gamerule.elytra_scaling true matches 0 run return fail
execute if score $sparrow.elytra.installed value matches ..0 run function echoes:player/elytra_scaling/_main
execute if score $sparrow.elytra.installed value matches ..0 run return fail

execute if score $sse.gamerule.monarch_mode true matches 1 run scoreboard players add @s sparrow.dash.charges_maximum 1
scoreboard players operation @s generic_m = @s sparrow.dash.charges_maximum

scoreboard players operation @s generic_a = @s Mind
scoreboard players operation @s[scores={Mind=..69}] generic_a /= #const.30 value
scoreboard players operation @s[scores={Mind=70..}] generic_a /= #const.20 value
execute unless entity @s[level=1..] run return fail
scoreboard players operation @s sparrow.dash.charges_maximum += @s generic_a

scoreboard players operation @s generic_a = @s Mind
scoreboard players remove @s generic_a 30
scoreboard players operation @s generic_a *= #const.10 value
scoreboard players operation @s sparrow.launch_strength += @s generic_a
# scoreboard players operation @s[scores={sparrow.on_ground=-1}] sparrow.glide.strength += @s generic_a

execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash.charges > @s generic_m run xp add @s -3 points
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash.charges > @s generic_m run function echoes:player/elytra_scaling/sprint_boost_particles
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash.charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @a[distance=.1..] ^ ^ ^3 1 0.8
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash.charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @s ^ ^ ^7 1 1.1
# execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash.charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @s ^ ^ ^10 1 0.8