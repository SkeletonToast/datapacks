function sparrow:in_water

scoreboard players set @a sparrow.is_dashing 0

scoreboard players add $sparrow.schedule value 1

scoreboard players add @a sparrow.on_ground 1
scoreboard players set @a[nbt={OnGround:0b}] sparrow.on_ground 0

execute as @a[advancements={sparrow:elytra=true},predicate=sparrow:trigger] run function sparrow:modify_item

# dash particles
execute as @a[gamemode=!spectator,scores={sparrow.dash_cooldown=1..}] at @s run particle small_gust ~ ~ ~ 0.2 0.2 0.2 0 3 normal @a[distance=.1..]
execute as @a[gamemode=!spectator,scores={sparrow.dash_cooldown=1..}] at @s anchored eyes run particle small_gust ^ ^ ^2 1 1 1 0 1 normal @s
execute as @a[gamemode=!spectator,scores={sparrow.dash_cooldown=1..}] at @s anchored eyes run particle small_gust ^ ^ ^ 0.5 0.5 0.5 0 1 normal @s

# dash reset
execute as @a[scores={sparrow.on_ground=1..}] run attribute @s air_drag_modifier modifier remove sparrow.dash.air_drag_modifier
execute as @a[scores={sparrow.on_ground=1..}] run attribute @s gravity modifier remove sparrow.dash.gravity
execute as @a[scores={sparrow.dash_cooldown=1..}] run function sparrow:movement/reduce_dash_cooldown
execute as @a[scores={sparrow.dash_cooldown=1..,Food=20}] run function sparrow:interval {interval:10,run:"sparrow:movement/reduce_dash_cooldown"}

# bhopping
# execute as @a[scores={sparrow.dash_cooldown=0}] run attribute @s friction_modifier modifier remove sparrow.dash.friction_modifier
# execute as @a if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run attribute @s friction_modifier modifier remove sparrow.dash.friction_modifier

# actual movement file
execute as @a if items entity @s armor.chest elytra run function sparrow:movement

# maximum dash charges
execute as @a[scores={sparrow.dash_cooldown=0,sparrow.on_ground=10..}] if score @s sparrow.dash_charges < @s sparrow.dash_charges_maximum run scoreboard players set @s sparrow.dash_charges 0
execute as @a[scores={sparrow.dash_cooldown=0,sparrow.on_ground=1..}] if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run scoreboard players set @s sparrow.dash_charges 0
scoreboard players set @a sparrow.dash_charges_maximum 2

# launch strength reset
scoreboard players set @a sparrow.launch_strength 9000
# scoreboard players add @a[predicate=sparrow:is/descending] sparrow.launch_strength 1000

scoreboard players set @s InWater -1