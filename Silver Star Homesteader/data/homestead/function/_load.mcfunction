function homestead:dependencies

function familiars:_load

function homestead:gamerule/_load
function homestead:characters/_load

execute unless score $homestead.calendar.total_days value matches 1.. run scoreboard players set $homestead.calendar.total_days value 1
execute unless score $homestead.total_days value matches 1.. run scoreboard players set $homestead.total_days value 1

scoreboard objectives add homestead.day_title_eligible dummy

scoreboard objectives add homestead.double_jump dummy

# statistics
scoreboard objectives add homestead.player_kills playerKillCount
scoreboard objectives add homestead.player_deaths killed_by:player
scoreboard objectives add homestead.fish_caught custom:fish_caught
scoreboard objectives add homestead.raids_triggered custom:raid_trigger
scoreboard objectives add homestead.raids_won custom:raid_win

    # mounted distance
    scoreboard objectives add homestead.distance_by_happy_ghast custom:happy_ghast_one_cm
    scoreboard objectives add homestead.distance_by_horse custom:horse_one_cm
    scoreboard objectives add homestead.distance_by_nautilus custom:nautilus_one_cm
    scoreboard objectives add homestead.distance_mounted dummy

function gamerule:custom/load {source:homestead,gamerule:month_length,default:56}
function gamerule:custom/load {source:homestead,gamerule:year_length,default:7}

    # one year is 392 days by default
# scoreboard players set $homestead.gamerule.month_length value 56
# scoreboard players set $homestead.gamerule.year_length value 7