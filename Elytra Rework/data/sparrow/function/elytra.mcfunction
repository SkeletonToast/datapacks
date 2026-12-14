# armor attribute
# attribute @s armor modifier add sparrow.elytra.armor -2 add_value

# dash
execute unless score @s sparrow.dash.used matches 0.. unless score @s sparrow.dash.used matches ..0 run scoreboard players set @s sparrow.dash.used 0

# buffering
scoreboard players set @s[scores={sparrow.dash.cooldown=7,sparrow.input.jump=1}] sparrow.dash.buffer -1
scoreboard players set @s[scores={sparrow.dash.buffer=0,sparrow.dash.cooldown=1..6,sparrow.input.jump=1}] sparrow.dash.buffer 1
scoreboard players set @s[scores={sparrow.on_ground=1}] sparrow.dash.buffer 0
scoreboard players set @s[scores={sparrow.dash.buffer=1,InWater=1..}] sparrow.dash.buffer 0

# dash triggering
execute as @s[gamemode=!spectator,scores={sparrow.input.jump=1},tag=!sparrow.dash.buffered] run function sparrow:movement/dash
execute as @s[gamemode=!spectator,scores={sparrow.dash.cooldown=0},tag=sparrow.dash.buffered] run function sparrow:movement/dash

# updating dash_used
scoreboard players set @s[scores={sparrow.on_ground=..0,sparrow.dash.used=-1,sparrow.input.jump=0}] sparrow.dash.used 0
scoreboard players set @s[scores={InWater=1..,sparrow.dash.used=0}] sparrow.dash.used -1
execute unless score @s sparrow.dash.used matches 1..2 run scoreboard players set @s[scores={sparrow.on_ground=1..}] sparrow.dash.used -1
scoreboard players add @s[scores={sparrow.dash.used=1..}] sparrow.dash.used 1

# gliding
scoreboard players operation @s sparrow.generic = @s sparrow.glide.time

scoreboard players set @s[scores={sparrow.glide.time=..-1,sparrow.input.jump=0},predicate=sparrow:input/sneak] sparrow.glide.time 0
scoreboard players set @s[scores={sparrow.glide.time=1..,sparrow.input.jump=0},predicate=!sparrow:input/sneak] sparrow.glide.time -5
execute as @s[gamemode=!spectator,scores={sparrow.on_ground=..0,sparrow.input.jump=1..,sparrow.dash.cooldown=1..}] run function sparrow:movement/glide
execute as @s[gamemode=!spectator,scores={sparrow.on_ground=..0}] if score @s sparrow.glide.time matches ..-1 run function sparrow:movement/glide
execute as @s[gamemode=!spectator,scores={sparrow.on_ground=..0},predicate=sparrow:input/sneak] run function sparrow:movement/glide
# execute as @s[gamemode=!spectator,scores={sparrow.on_ground=..0,sparrow.input.jump=1..},predicate=sparrow:input/sneak] run function sparrow:movement/glide

execute as @s[scores={sparrow.glide.time=1..,sparrow.on_ground=1..,sparrow.dash.cooldown=1..}] run function sparrow:movement/hard_landing
scoreboard players set @s[scores={sparrow.on_ground=2..}] sparrow.glide.time 0