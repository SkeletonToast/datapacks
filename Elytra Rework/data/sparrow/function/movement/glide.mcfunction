function sparrow:interval {interval:7,run:"function sparrow:durability/main {value:1}"}
execute if score @s sparrow.durability matches ..0 run return fail

scoreboard players set @s[predicate=sparrow:input/sneak] sparrow.glide_time 0
scoreboard players add @s sparrow.glide_time 1

attribute @s air_drag_modifier modifier add sparrow.glide.air_drag_modifier -0.8 add_multiplied_total
attribute @s gravity modifier add sparrow.glide.gravity -0.5 add_multiplied_total
attribute @s fall_damage_multiplier modifier add sparrow.glide.fall_damage_multiplier -1 add_multiplied_total
attribute @s step_height modifier add sparrow.glide.step_height 20 add_multiplied_total