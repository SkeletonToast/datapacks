# dependency failures
execute unless data storage silver_star_library installed run return fail

# ssid tracking
function ssid:api/track_data {namespace:homestead,path:data}

# gamerules
function homestead:gamerule/_tick

# day tracker
execute unless score $day value matches 1.. run scoreboard players set $day value 1
execute unless score $homestead.calendar.day value matches 1.. run scoreboard players set $homestead.calendar.day value 1
execute unless score $homestead.calendar.month value matches 1.. run scoreboard players set $homestead.calendar.month value 1
execute unless score $homestead.calendar.year value matches 1.. run scoreboard players set $homestead.calendar.year value 1

execute if score $day_time value matches 23000 as @a[scores={homestead.day_title_eligible=1,Dimension=1}] run function homestead:days/dawn
    # calendar function is now run at dawn, so it's easy to synchronize everything
execute if score $day_time value matches 13000 as @a[scores={homestead.day_title_eligible=1,Dimension=1}] run function homestead:days/dusk
execute if score $day_time value matches 6000 run function homestead:days/calculations/align_moon_phase
scoreboard players set @a homestead.day_title_eligible 1

execute if score $day_time value matches 6000 if entity @a[scores={Dimension=1}] run function homestead:days/advance_time_false
execute if score $day_time value matches 13000 if entity @a[scores={Dimension=1}] run function homestead:days/advance_time_false
execute if score $day_time value matches 18000 if entity @a[scores={Dimension=1}] run function homestead:days/advance_time_false
execute if score $day_time value matches 23000 if entity @a[scores={Dimension=1}] run function homestead:days/advance_time_false

execute as @a run function homestead:statistics

        execute unless score $homestead.gamerule.experimental_features true matches 1 run return fail
# testing zone
    # double jump / vault - don't run if they're sparrow eligible
    # clear freeze
    scoreboard players set @a[scores={OnGround=1}] homestead.double_jump -1
    scoreboard players set @a[scores={homestead.double_jump=-1,OnGround=0},predicate=!ss_lib:input/jump] homestead.double_jump 0
    # execute as @a[scores={homestead.double_jump=0},predicate=ss_lib:input/jump,predicate=ss_lib:is/ascending] at @s anchored feet rotated ~90 ~ unless block ^0.5 ^ ^ #ss_lib:non_solid_blocks positioned ~ ~1.2 ~ if block ^0.5 ^ ^ #ss_lib:non_solid_blocks run scoreboard players set @a homestead.double_jump 1
    execute as @a[scores={homestead.double_jump=0},predicate=ss_lib:input/jump] at @s anchored feet rotated ~90 ~ unless block ^0.5 ^ ^ #ss_lib:non_solid_blocks positioned ~ ~1.2 ~ if block ^0.5 ^ ^ #ss_lib:non_solid_blocks run scoreboard players set @a homestead.double_jump 1
    # execute as @a[scores={homestead.double_jump=0},predicate=ss_lib:input/jump,predicate=ss_lib:is/ascending] run scoreboard players set @a homestead.double_jump 1
    execute as @a[scores={homestead.double_jump=1..}] unless items entity @s armor.chest elytra run function homestead:double_jump
    execute as @a[scores={homestead.double_jump=-1}] run attribute @s air_drag_modifier modifier remove double_jump.air_drag_modifier