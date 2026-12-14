$scoreboard players set $strength player_motion.api.launch $(launch_strength)

execute if score @s sparrow.dash.direction matches -1 run scoreboard players set $x player_motion.api.launch 0
execute if score @s sparrow.dash.direction matches -1 run scoreboard players set $z player_motion.api.launch 0
$execute if score @s sparrow.dash.direction matches -1 run scoreboard players set $y player_motion.api.launch $(launch_strength)
# scoreboard players operation $y player_motion.api.launch *= #const.5 value
# scoreboard players operation $y player_motion.api.launch /= #const.6 value
execute if score @s sparrow.dash.direction matches -1 at @s run function player_motion:api/launch_xyz

execute if score @s sparrow.dash.direction matches 0 at @s anchored eyes facing ^ ^ ^1 run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 1 at @s anchored eyes facing ^-1 ^ ^2 run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 2 at @s anchored eyes facing ^-1 ^.2 ^ run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 3 at @s anchored eyes facing ^-1 ^ ^-2 run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 4 at @s anchored eyes facing ^ ^ ^-1 run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 5 at @s anchored eyes facing ^1 ^ ^-2 run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 6 at @s anchored eyes facing ^1 ^.2 ^ run function player_motion:api/launch_looking
execute if score @s sparrow.dash.direction matches 7 at @s anchored eyes facing ^1 ^ ^2 run function player_motion:api/launch_looking