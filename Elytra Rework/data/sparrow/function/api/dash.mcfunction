# attributes
attribute @s air_drag_modifier modifier add sparrow.dash.air_drag_modifier -0.5 add_multiplied_total
# attribute @s[predicate=sparrow:is/descending] gravity modifier add sparrow.dash.gravity -0.5 add_multiplied_total
attribute @s gravity modifier add sparrow.dash.gravity -0.2 add_multiplied_total
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier 0.3 add_multiplied_total

# bhopping
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier -0.8 add_multiplied_total

execute store result storage sparrow:launch strength int 1 run scoreboard players get @s sparrow.launch_strength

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

scoreboard players set @s sparrow.is_dashing 1