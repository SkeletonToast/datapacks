# failure conditions
execute unless score @s sparrow.dash.used matches 0 run return fail
execute if score @s sparrow.on_ground matches 1 run return fail
execute if score @s sparrow.dash.cooldown matches 1.. run return fail
execute if score @s sparrow.dash.charges >= @s sparrow.dash.charges_maximum run return fail
execute if score @s Food matches ..6 run return fail
execute if score @s InWater matches 1.. run return fail
scoreboard players set @s[gamemode=creative,nbt={abilities:{flying:1b}}] sparrow.dash.charges 0
execute as @s[gamemode=creative,nbt={abilities:{flying:1b}}] run return fail
execute at @s if block ~ ~ ~ #minecraft:climbable run return fail

# dash charges
scoreboard players add @s sparrow.dash.charges 1
execute if score @s sparrow.dash.charges < @s sparrow.dash.charges_maximum run scoreboard players set @s generic_a 500
execute if score @s sparrow.dash.charges < @s sparrow.dash.charges_maximum run scoreboard players operation @s generic_a *= @s sparrow.dash.charges
execute if score @s sparrow.dash.charges < @s sparrow.dash.charges_maximum run scoreboard players remove @s generic_a 500
    # my lazy way to scale down by 1 effective charge
execute if score @s sparrow.dash.charges < @s sparrow.dash.charges_maximum run scoreboard players operation @s sparrow.launch_strength -= @s generic_a

# checking durability, if elytra is broken it terminates
function sparrow:durability/main {value:2}
execute if score @s sparrow.durability matches ..0 run return fail

function sparrow:api/dash
scoreboard players add @s sparrow.glide.strength 100

scoreboard players set @s sparrow.dash.buffer 0

execute if score @s sparrow.dash.charges >= @s sparrow.dash.charges_maximum run scoreboard players add @s sparrow.dash.used 1
execute if score @s sparrow.dash.charges >= @s sparrow.dash.charges_maximum run scoreboard players set @s sparrow.dash.cooldown 30
execute if score @s sparrow.dash.charges >= @s sparrow.dash.charges_maximum run scoreboard players operation @s sparrow.dash.cooldown *= @s sparrow.dash.charges_maximum
execute if score @s sparrow.dash.charges < @s sparrow.dash.charges_maximum run scoreboard players set @s sparrow.dash.cooldown 7