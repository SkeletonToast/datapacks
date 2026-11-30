scoreboard objectives add sparrow.glide_time dummy
scoreboard objectives add sparrow.on_ground dummy
scoreboard objectives add InWater dummy
scoreboard objectives add sparrow.dash_used dummy
scoreboard objectives add sparrow.dash_cooldown dummy
scoreboard objectives add sparrow.dash_charges dummy
scoreboard objectives add sparrow.dash_charges_maximum dummy

scoreboard objectives add sparrow.is_dashing dummy

scoreboard objectives add sparrow.dash_buffer dummy

scoreboard objectives add sparrow.launch_strength dummy
scoreboard objectives add sparrow.glide_strength dummy

scoreboard objectives add value dummy

scoreboard objectives add sparrow.durability dummy
scoreboard objectives add generic_a dummy
scoreboard objectives add generic_b dummy
scoreboard objectives add generic_c dummy

scoreboard objectives add Food food

execute unless score $sparrow.elytra.installed value matches -1..1 run scoreboard players set $sparrow.elytra.installed value 1