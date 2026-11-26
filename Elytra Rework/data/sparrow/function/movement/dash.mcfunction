# failure conditions
execute unless score @s sparrow.dash_used matches 0 run return fail
execute if score @s sparrow.on_ground matches 1 run return fail
execute if score @s sparrow.dash_cooldown matches 1.. run return fail
execute if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run return fail
execute if score @s Food matches ..6 run return fail
execute if score @s InWater matches 1.. run return fail

# dash charges
scoreboard players add @s sparrow.dash_charges 1
execute if score @s sparrow.dash_charges < @s sparrow.dash_charges_maximum run scoreboard players set @s generic_a 500
execute if score @s sparrow.dash_charges < @s sparrow.dash_charges_maximum run scoreboard players operation @s generic_a *= @s sparrow.dash_charges
execute if score @s sparrow.dash_charges < @s sparrow.dash_charges_maximum run scoreboard players operation @s sparrow.launch_strength -= @s generic_a

# checking durability, if elytra is broken it terminates
function sparrow:durability/main {value:2}
execute if score @s sparrow.durability matches ..0 run return fail

# attributes
attribute @s air_drag_modifier modifier add sparrow.dash.air_drag_modifier -0.5 add_multiplied_total
# attribute @s[predicate=sparrow:is/descending] gravity modifier add sparrow.dash.gravity -0.5 add_multiplied_total
attribute @s gravity modifier add sparrow.dash.gravity -0.2 add_multiplied_total
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier 0.3 add_multiplied_total

# bhopping
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier -0.8 add_multiplied_total

execute store result storage sparrow:launch strength int 1 run scoreboard players get @s sparrow.launch_strength
    # this is here so that it's modifiable with other datapacks

# cosmetic effects
function sparrow:launch with storage sparrow:launch
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @a[distance=.1..] ^ ^ ^ 0.5 1.2
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @s ^ ^ ^3 0.5 1.2
execute at @s positioned ^ ^ ^ run particle gust_emitter_large
# execute as @s[x_rotation=180..,predicate=sparrow:is/super_dashing] at @s anchored eyes run particle small_gust ^ ^ ^5 10 10 10 0 100 normal @s
# execute as @s[x_rotation=180..,predicate=sparrow:is/super_dashing] run say SUPER DASH
# function sparrow:elytra_output {data:"Motion[1]"}
# function sparrow:elytra_output {data:"Pos[1]"}
# .2118
# .3602
# .1292
# .4994

execute if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run scoreboard players add @s sparrow.dash_used 1
execute if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run scoreboard players set @s sparrow.dash_cooldown 40
execute if score @s sparrow.dash_charges >= @s sparrow.dash_charges_maximum run scoreboard players operation @s sparrow.dash_cooldown *= @s sparrow.dash_charges_maximum
execute if score @s sparrow.dash_charges < @s sparrow.dash_charges_maximum run scoreboard players set @s sparrow.dash_cooldown 7

scoreboard players set @s sparrow.dash_buffer 0
scoreboard players set @s sparrow.glide_time -10
function sparrow:movement/glide

scoreboard players set @s sparrow.is_dashing 1