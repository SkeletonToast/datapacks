function sparrow:interval {interval:10,run:"function sparrow:durability/main {value:1}"}

# removing attributes
attribute @s air_drag_modifier modifier remove sparrow.glide.air_drag_modifier
attribute @s gravity modifier remove sparrow.glide.gravity

# execute if score @s sparrow.generic < @s sparrow.glide.time run return fail
execute if score @s sparrow.durability matches ..0 run return fail
execute if score @s InWater matches 1.. run return fail
execute as @s[gamemode=creative,nbt={abilities:{flying:1b}}] run return fail

# execute unless score @s sparrow.glide.time matches -1 run scoreboard players add @s sparrow.glide.time 1
# scoreboard players add @s[scores={sparrow.glide.time=-1,sparrow.input.jump=0}] sparrow.glide.time 1
scoreboard players add @s sparrow.glide.time 1

# glide strength calculation
scoreboard players remove @s[scores={sparrow.glide.strength=101..}] sparrow.glide.strength 1
scoreboard players remove @s[scores={sparrow.glide.strength=201..,sparrow.input.jump=1..}] sparrow.glide.strength 2

# gravity
execute unless predicate sparrow:is/ascending as @s[scores={sparrow.glide.time=..0,sparrow.glide.strength=..1000}] store result storage sparrow:elytra \
    glide_gravity float -0.001 run scoreboard players get @s sparrow.glide.strength
execute unless predicate sparrow:is/ascending as @s[scores={sparrow.glide.time=..0}] unless score @s sparrow.glide.strength matches ..1000 run data modify storage sparrow:elytra \
    glide_gravity set value -0.9
execute unless predicate sparrow:is/ascending unless score @s sparrow.glide.time matches ..0 store result storage sparrow:elytra \
    glide_gravity float -0.001 run scoreboard players get @s sparrow.glide.strength
execute if predicate sparrow:is/ascending as @s[scores={sparrow.glide.time=..0,sparrow.glide.strength=..1000}] store result storage sparrow:elytra \
    glide_gravity float -0.0001 run scoreboard players get @s sparrow.glide.strength
execute if predicate sparrow:is/ascending as @s[scores={sparrow.glide.time=..0}] unless score @s sparrow.glide.strength matches ..1000 run data modify storage sparrow:elytra \
    glide_gravity set value -0.3
execute if predicate sparrow:is/ascending unless score @s sparrow.glide.time matches ..0 store result storage sparrow:elytra \
    glide_gravity float -0.0001 run scoreboard players get @s sparrow.glide.strength
# execute as @s[scores={sparrow.input.jump=0}] unless score @s sparrow.glide.time matches ..0 store result storage sparrow:elytra glide_gravity float -0.001 run scoreboard players get @s sparrow.glide.strength
# execute as @s[scores={sparrow.input.jump=1..}] unless score @s sparrow.glide.time matches ..0 store result storage sparrow:elytra glide_gravity float -0.0002 run scoreboard players get @s sparrow.glide.strength

# air drag modifier
scoreboard players operation @s generic_a = @s sparrow.glide.strength
scoreboard players add @s generic_a 300
data modify storage sparrow:elytra glide_air_drag_modifier set value 0
execute unless score @s sparrow.input.jump matches 1.. unless score @s sparrow.glide.time matches ..-1 if score @s sparrow.dash.direction matches -1 \
    if predicate sparrow:is/ascending store result storage sparrow:elytra \
    glide_air_drag_modifier float -0.00025 run scoreboard players get @s generic_a
execute unless score @s sparrow.input.jump matches 1.. unless score @s sparrow.glide.time matches ..-1 if score @s sparrow.dash.direction matches -1 \
    unless predicate sparrow:is/ascending store result storage sparrow:elytra \
    glide_air_drag_modifier float -0.00075 run scoreboard players get @s generic_a
execute unless score @s sparrow.input.jump matches 1.. unless score @s sparrow.glide.time matches ..-1 unless score @s sparrow.dash.direction matches -1 \
    store result storage sparrow:elytra \
    glide_air_drag_modifier float -0.001 run scoreboard players get @s generic_a
# execute unless score @s sparrow.input.jump matches 1.. unless score @s sparrow.glide.time matches ..-1 \
    store result storage sparrow:elytra glide_air_drag_modifier float -0.001 run scoreboard players get @s generic_a

function sparrow:movement/glide_attributes with storage sparrow:elytra