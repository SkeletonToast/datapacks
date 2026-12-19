# these are necessary to run the functions that instantiate the rest of the constants
scoreboard players set #const.-1 value -1
scoreboard players set #const.10 value 10
scoreboard players set #const.1000 value 1000
scoreboard players set #const.10000 value 10000
scoreboard players set #const.100000 value 100000
scoreboard players set #const.1000000 value 1000000
scoreboard players set #const.-1000 value -1000
scoreboard players set #const.-10000 value -10000
scoreboard players set #const.-100000 value -100000
scoreboard players set #const.-1000000 value -1000000

scoreboard players set #const.MAX value 2147483647
scoreboard players set #const.MIN value -2147483647

execute unless entity @a run schedule function ss_lib:load_constants 10s
execute unless entity @a run return fail

execute as @r run function run:recur_macro {function:"ss_lib:internal/set_constants",r:100}
execute as @r run function run:recur_macro {function:"ss_lib:internal/set_constants_negative",r:100}