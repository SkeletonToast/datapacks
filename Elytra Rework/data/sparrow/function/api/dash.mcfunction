# attributes
attribute @s air_drag_modifier modifier add sparrow.dash.air_drag_modifier -0.5 add_multiplied_total
attribute @s gravity modifier add sparrow.dash.gravity -0.2 add_multiplied_total

# bhopping
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier -0.8 add_multiplied_total

execute store result storage sparrow:elytra launch_strength int 1 run scoreboard players get @s sparrow.launch_strength

# figuring out launch direction
scoreboard players set @s sparrow.dash.direction -1

scoreboard players set @s[predicate=sparrow:input/forward] sparrow.dash.direction 0
scoreboard players set @s[scores={sparrow.dash.direction=0},predicate=sparrow:input/backward] sparrow.dash.direction -1

scoreboard players set @s[scores={sparrow.dash.direction=-1},predicate=sparrow:input/backward] sparrow.dash.direction 4
scoreboard players set @s[scores={sparrow.dash.direction=4},predicate=sparrow:input/forward] sparrow.dash.direction -1

scoreboard players set @s[scores={sparrow.dash.direction=0},predicate=sparrow:input/right] sparrow.dash.direction 1
scoreboard players set @s[scores={sparrow.dash.direction=1},predicate=sparrow:input/left] sparrow.dash.direction 0

scoreboard players set @s[scores={sparrow.dash.direction=4},predicate=sparrow:input/right] sparrow.dash.direction 3
scoreboard players set @s[scores={sparrow.dash.direction=3},predicate=sparrow:input/left] sparrow.dash.direction 4

scoreboard players set @s[scores={sparrow.dash.direction=0},predicate=sparrow:input/left] sparrow.dash.direction 7
scoreboard players set @s[scores={sparrow.dash.direction=7},predicate=sparrow:input/right] sparrow.dash.direction 4

scoreboard players set @s[scores={sparrow.dash.direction=4},predicate=sparrow:input/left] sparrow.dash.direction 5
scoreboard players set @s[scores={sparrow.dash.direction=5},predicate=sparrow:input/right] sparrow.dash.direction 0

scoreboard players set @s[scores={sparrow.dash.direction=-1},predicate=sparrow:input/right] sparrow.dash.direction 2
scoreboard players set @s[scores={sparrow.dash.direction=2},predicate=sparrow:input/left] sparrow.dash.direction -1

scoreboard players set @s[scores={sparrow.dash.direction=-1},predicate=sparrow:input/left] sparrow.dash.direction 6
scoreboard players set @s[scores={sparrow.dash.direction=6},predicate=sparrow:input/right] sparrow.dash.direction -1

function sparrow:launch with storage sparrow:elytra

# cosmetic effects
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @a[distance=.1..] ^ ^ ^ .5 1
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @s ^ ^ ^3 .5 1
execute at @s anchored eyes run playsound block.wool.place player @s ^ ^ ^3 .5 0.5
execute at @s positioned ^ ^ ^ run particle gust_emitter_large

scoreboard players set @s sparrow.is_dashing 1

scoreboard players set @s sparrow.glide.time -3