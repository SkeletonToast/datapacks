function echoes:dependencies

function ss_lib:_load
function ss_armory:_load
function ss_lib:status/_load
function talisman:_load

function sse.dev:_load

function echoes:monsters/_load
# function echoes:classes/_load
function echoes:campfires/_load

function echoes:stats/_load
function echoes:elixir/_load
function echoes:player/_load
# function echoes:artifacts/_load

execute unless score $homestead.gamerule.character_limit value matches 7.. run scoreboard players set $homestead.gamerule.character_limit value 7
gamerule natural_health_regeneration false
gamerule players_sleeping_percentage 101
gamerule keep_inventory true

# calendar stuff
execute unless score $homestead.calendar.total_days value matches 465029.. run scoreboard players set $homestead.calendar.total_days value 465029
# 3/6/1187: 465029
function gamerule:set_range {source:homestead,gamerule:month_length,value:56}
function gamerule:set_range {source:homestead,gamerule:year_length,value:7}

function echoes:scheduled/10t
function echoes:scheduled/20t
function echoes:scheduled/40t
function echoes:scheduled/10s
# function echoes:scheduled/heartbeat

scoreboard objectives add luck_chance dummy

execute as @a[scores={ssid=528}] run function ss_lib:load_message {namespace:"ֆɨʟʋɛʀ ֆȶǟʀ",datapack:"Echoes Core"}