execute as @a run attribute @s minecraft:gravity modifier remove echoes:glide.gravity
execute as @a run attribute @s minecraft:fall_damage_multiplier modifier remove echoes:glide.fall_damage_multiplier

scoreboard players set @a[scores={OnGround=0,input.jump=..0}] GlideEligible 1
scoreboard players set @a[scores={OnGround=1}] GlideEligible 0
scoreboard players set @a[scores={FallFlying=1}] GlideEligible 0

scoreboard players set @a[scores={GlideEligible=1,input.jump=1..}] GlideTime 120
execute as @a[predicate=!ss_lib:is/falling,scores={GlideTime=1..}] run scoreboard players set @s GlideTime 90

scoreboard players set @a[scores={input.jump=..0}] GlideTime 0
execute as @a[predicate=!ss_lib:is/descending] run scoreboard players set @s GlideTime 0
execute as @a[scores={GlideEligible=0}] run scoreboard players set @s GlideTime 0

execute as @a[scores={GlideTime=1..}] run function parse:decimal {score:"@s GlideTime",function:"echoes:player/movement/glide_gravity_apply",scale:-0.01}