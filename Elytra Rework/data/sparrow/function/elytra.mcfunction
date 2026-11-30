# armor attribute
attribute @s armor modifier add sparrow.elytra.armor -2 add_value

# dash
execute unless score @s sparrow.dash_used matches 0.. unless score @s sparrow.dash_used matches ..0 run scoreboard players set @s sparrow.dash_used 0

scoreboard players set @s[scores={sparrow.dash_cooldown=7},predicate=sparrow:input/jump] sparrow.dash_buffer -1
scoreboard players set @s[scores={sparrow.dash_buffer=0,sparrow.dash_cooldown=1..6},predicate=sparrow:input/jump] sparrow.dash_buffer 1
scoreboard players set @s[scores={sparrow.on_ground=1}] sparrow.dash_buffer 0
scoreboard players set @s[scores={sparrow.dash_buffer=1,InWater=1..}] sparrow.dash_buffer 0

execute as @s[gamemode=!spectator,tag=!sparrow.dash_buffered,predicate=sparrow:input/jump] run function sparrow:movement/dash
execute as @s[gamemode=!spectator,scores={sparrow.dash_cooldown=0},tag=sparrow.dash_buffered] run function sparrow:movement/dash

scoreboard players set @s[scores={sparrow.on_ground=..0,sparrow.dash_used=-1},predicate=!sparrow:input/jump] sparrow.dash_used 0
scoreboard players set @s[scores={InWater=1..,sparrow.dash_used=0}] sparrow.dash_used -1
execute unless score @s sparrow.dash_used matches 1..2 run scoreboard players set @s[scores={sparrow.on_ground=1..}] sparrow.dash_used -1
scoreboard players add @s[scores={sparrow.dash_used=1..}] sparrow.dash_used 1

# glide
attribute @s[scores={sparrow.glide_time=0}] air_drag_modifier modifier remove sparrow.glide.air_drag_modifier
attribute @s[scores={sparrow.glide_time=0}] step_height modifier remove sparrow.glide.step_height
attribute @s[scores={sparrow.glide_time=0}] gravity modifier remove sparrow.glide.gravity
attribute @s[scores={sparrow.glide_time=0}] safe_fall_distance modifier remove sparrow.glide.safe_fall_distance

execute as @s[scores={sparrow.on_ground=..0},predicate=sparrow:input/sneak] unless score @s sparrow.glide_time matches ..-1 run function sparrow:movement/glide

scoreboard players set @s[scores={sparrow.glide_time=1..},predicate=!sparrow:input/sneak] sparrow.glide_time -5
execute as @s[gamemode=!spectator,scores={sparrow.glide_time=..-1},predicate=!sparrow:input/sneak] run function sparrow:movement/glide

execute as @s[scores={sparrow.glide_time=1..,sparrow.on_ground=1..,sparrow.dash_cooldown=1..}] run function sparrow:movement/hard_landing
scoreboard players set @s[scores={sparrow.on_ground=1..}] sparrow.glide_time 0