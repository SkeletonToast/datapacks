scoreboard players set @a generic_a 0
scoreboard players set @a[nbt={OnGround:1b}] generic_a 1
execute as @a[scores={generic_a=0}] run function sparrow:off_ground
execute as @a[scores={generic_a=1}] run function sparrow:on_ground
scoreboard players add @a sparrow.input.jump 0
scoreboard players add @a[scores={sparrow.input.jump=0..},predicate=sparrow:input/jump] sparrow.input.jump 1
scoreboard players set @a[scores={sparrow.input.jump=-1},predicate=!sparrow:input/jump] sparrow.input.jump 0
scoreboard players set @a[scores={sparrow.input.jump=1..},predicate=!sparrow:input/jump] sparrow.input.jump -1
scoreboard players set @a[scores={sparrow.on_ground=1..}] sparrow.input.jump -1

# execute as @a[advancements={sparrow:elytra=true}] run attribute @s armor modifier remove sparrow.elytra.armor
    # scrapped armor penalty
    # this is here so that it's still run even if the pack is uninstalled

# uninstalled modifier
execute if score $sparrow.elytra.installed value matches ..0 as @a[scores={sparrow.on_ground=-1},advancements={sparrow:elytra=true},predicate=!sparrow:glider] run function sparrow:modify/unmodify {slot:armor.chest}

# if installed
execute if score $sparrow.elytra.installed value matches ..0 run return fail

# general stuff
function sparrow:in_water
scoreboard players set @a sparrow.is_dashing 0
scoreboard players add $sparrow.schedule value 1
execute as @a[scores={sparrow.on_ground=-1},advancements={sparrow:elytra=true},predicate=sparrow:glider] run function sparrow:modify/modify
# execute as @a[scores={sparrow.on_ground=-1},advancements={sparrow:elytra=true},predicate=sparrow:repair_cost] run function sparrow:modify/repair_cost

# dash particles
execute as @a[gamemode=!spectator,scores={sparrow.dash.cooldown=1..}] at @s run particle small_gust ~ ~ ~ 0.2 0.2 0.2 0 3 normal @a[distance=.1..]
execute as @a[gamemode=!spectator,scores={sparrow.dash.cooldown=1..}] at @s anchored eyes run particle small_gust ^ ^ ^2 1 1 1 0 1 normal @s
execute as @a[gamemode=!spectator,scores={sparrow.dash.cooldown=1..}] at @s anchored eyes run particle small_gust ^ ^ ^ 0.5 0.5 0.5 0 1 normal @s

# dash reset
execute as @a[scores={sparrow.on_ground=1..}] run attribute @s air_drag_modifier modifier remove sparrow.dash.air_drag_modifier
execute as @a[scores={sparrow.on_ground=1..}] run attribute @s gravity modifier remove sparrow.dash.gravity
execute as @a[scores={sparrow.dash.cooldown=1..}] run function sparrow:movement/reduce_dash_cooldown
execute as @a[scores={sparrow.dash.cooldown=1..,Food=20}] run function sparrow:interval {interval:10,run:"sparrow:movement/reduce_dash_cooldown"}

# bhopping
# execute as @a[scores={sparrow.dash.cooldown=0}] run attribute @s friction_modifier modifier remove sparrow.dash.friction_modifier
# execute as @a if score @s sparrow.dash.charges >= @s sparrow.dash.charges_maximum run attribute @s friction_modifier modifier remove sparrow.dash.friction_modifier

# actual movement file
execute as @a[advancements={sparrow:elytra=true}] if items entity @s armor.chest elytra run function sparrow:elytra

# glide
execute as @a[scores={sparrow.glide.time=0}] run attribute @s air_drag_modifier modifier remove sparrow.glide.air_drag_modifier
execute as @a[scores={sparrow.glide.time=0}] run attribute @s gravity modifier remove sparrow.glide.gravity
execute as @a[scores={sparrow.glide.time=0}] run attribute @s step_height modifier remove sparrow.glide.step_height
execute as @a[scores={sparrow.glide.time=0}] run attribute @s fall_damage_multiplier modifier remove sparrow.glide.fall_damage_multiplier

function sparrow:interval {interval:10,run:"execute as @a[scores={sparrow.glide.time=1..,sparrow.dash.used=1..}] at @s anchored eyes run playsound minecraft:item.armor.equip_elytra player @a ^ ^ ^3 .5 1"}
function sparrow:interval {interval:10,run:"execute as @a[scores={sparrow.glide.time=1..,sparrow.dash.used=0}] at @s anchored eyes run playsound minecraft:item.armor.equip_elytra player @a ^ ^ ^1 .5 1"}
# maximum dash charges
scoreboard players set @a[scores={sparrow.dash.cooldown=0,sparrow.on_ground=1..}] sparrow.dash.charges 0
scoreboard players set @a sparrow.dash.charges_maximum 2

# launch strength reset
scoreboard players set @a sparrow.launch_strength 8000
scoreboard players set @a[scores={sparrow.on_ground=1..}] sparrow.glide.strength 600
scoreboard players remove @a[scores={sparrow.glide.time=1..,sparrow.glide.strength=1..}] sparrow.glide.strength 1
# execute as @a[scores={sparrow.glide.time=1..}] run function parse:simple {score:"@s sparrow.glide.time",function:"ss_lib:output_test"}
# execute as @a[scores={sparrow.glide.time=1..}] run function parse:simple {score:"@s sparrow.glide.strength",function:"ss_lib:output_test"}

scoreboard players set @a InWater -1