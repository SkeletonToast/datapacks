scoreboard objectives add sparrow.on_ground dummy
scoreboard objectives add InWater dummy
scoreboard objectives add sparrow.dash.used dummy
scoreboard objectives add sparrow.dash.cooldown dummy
scoreboard objectives add sparrow.dash.charges dummy
scoreboard objectives add sparrow.dash.charges_maximum dummy
scoreboard objectives add sparrow.dash.direction dummy
scoreboard objectives add sparrow.input.jump dummy

scoreboard objectives add sparrow.is_dashing dummy

scoreboard objectives add sparrow.dash.buffer dummy

scoreboard objectives add sparrow.launch_strength dummy
scoreboard objectives add sparrow.glide.time dummy
scoreboard objectives add sparrow.glide.strength dummy

scoreboard objectives add value dummy
function sparrow:dev/const/_load {limit:10}

scoreboard objectives add sparrow.durability dummy
scoreboard objectives add sparrow.generic dummy
scoreboard objectives add generic_a dummy
scoreboard objectives add generic_b dummy
scoreboard objectives add generic_c dummy

scoreboard objectives add Food food

execute unless score $sparrow.elytra.installed value matches -1..1 run scoreboard players set $sparrow.elytra.installed value 1