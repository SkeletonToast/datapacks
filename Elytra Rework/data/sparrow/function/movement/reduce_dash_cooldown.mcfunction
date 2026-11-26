execute if score @s[scores={sparrow.glide_time=1..}] sparrow.dash_charges >= @s sparrow.dash_charges_maximum run return fail
scoreboard players remove @s[scores={sparrow.dash_cooldown=1},predicate=!sparrow:input/jump] sparrow.dash_cooldown 1
scoreboard players remove @s[scores={sparrow.dash_cooldown=2..}] sparrow.dash_cooldown 1