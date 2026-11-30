# attributes
attribute @s air_drag_modifier modifier add sparrow.dash.air_drag_modifier -0.5 add_multiplied_total
attribute @s gravity modifier add sparrow.dash.gravity -0.2 add_multiplied_total

# bhopping
# attribute @s friction_modifier modifier add sparrow.dash.friction_modifier -0.8 add_multiplied_total

execute store result storage sparrow:elytra launch_strength int 1 run scoreboard players get @s sparrow.launch_strength

# cosmetic effects
function sparrow:launch with storage sparrow:elytra
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @a[distance=.1..] ^ ^ ^ 0.5 1.2
execute at @s anchored eyes run playsound entity.ender_dragon.flap player @s ^ ^ ^3 0.5 1.2
execute at @s positioned ^ ^ ^ run particle gust_emitter_large

scoreboard players set @s sparrow.is_dashing 1

scoreboard players set @s sparrow.glide_time -3