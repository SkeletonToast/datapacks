# dependency failures
execute unless data storage silver_star_library installed run return fail
execute unless data storage silver_star_armory installed run return fail
execute unless data storage silver_star_homestead installed run return fail

scoreboard players set @a luck_chance -1

scoreboard players remove $echoes.schedule.heartbeat value 1
execute if score $echoes.schedule.heartbeat value matches -1.. run scoreboard players set $echoes.schedule.heartbeat value 28

function ss_lib:_pre_function
function ss_lib:status/_pre_function
function echoes:elixir/_pre_function
function echoes:stats/_pre_function
function echoes:player/_pre_function

# function echoes:classes/_pre_function
# function echoes:classes/_tick

function echoes:ambient/_tick

function echoes:player/_tick
function ss_armory:_tick
function ss_lib:status/_tick
function echoes:stats/_tick
# i moved feat assignment to player, since it's mostly related to things that happen in echoes mechanics,
    # so if there's an issue, check there

function talisman:_tick

# campfires
function echoes:campfires/_tick

# function ss_lib:fetch/health {s:"@a",bypass_check:true}

# death coords
function ss_lib:deathcoords

# execute as @a if items entity @s weapon.* *[custom_data~{artifact:{}}] run tag @s add HoldingArtifact
# execute as @a[tag=HoldingArtifact] run function echoes:artifacts/_tick
# tag @a remove HoldingArtifact

function echoes:monsters/_tick

function sse.dev:_tick

function echoes:player/_post_function
function ss_lib:_post_function
function ss_lib:status/_post_function
function sse.dev:_post_function