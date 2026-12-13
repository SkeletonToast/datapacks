execute if score @s[scores={sparrow.glide.time=1..}] sparrow.dash.charges >= @s sparrow.dash.charges_maximum run return fail
scoreboard players remove @s[scores={sparrow.dash.cooldown=1},predicate=!sparrow:input/jump] sparrow.dash.cooldown 1
scoreboard players remove @s[scores={sparrow.dash.cooldown=2..}] sparrow.dash.cooldown 1