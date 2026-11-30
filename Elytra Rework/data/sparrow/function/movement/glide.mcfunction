function sparrow:interval {interval:7,run:"function sparrow:durability/main {value:1}"}
execute if score @s sparrow.durability matches ..0 run return fail

scoreboard players add @s sparrow.glide_time 1

# glide strength calculation
scoreboard players remove @s[scores={sparrow.glide_strength=1001..}] sparrow.glide_strength 10
execute if score @s sparrow.glide_time matches ..0 if score @s sparrow.glide_strength matches ..1000 store result storage sparrow:elytra glide_gravity float -0.001 run scoreboard players get @s sparrow.glide_strength
execute if score @s sparrow.glide_time matches ..0 unless score @s sparrow.glide_strength matches ..100 run data modify storage sparrow:elytra glide_gravity set value -1
execute unless score @s sparrow.glide_time matches ..0 store result storage sparrow:elytra glide_gravity float -0.001 run scoreboard players get @s sparrow.glide_strength
scoreboard players operation @s generic_a = @s sparrow.glide_strength
scoreboard players add @s generic_a 300
execute store result storage sparrow:elytra glide_air_drag_modifier float -0.001 run scoreboard players get @s generic_a

function sparrow:movement/glide_attributes with storage sparrow:elytra