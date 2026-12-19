scoreboard players set @s generic_b 2
$scoreboard players set @s generic_e $(id)
$scoreboard players set @s ss_lib.bitpack.verify $(id)
function math:power/score {base_score:"@s generic_b",exponent_score:"@s generic_e"}

# error catch
execute unless score @s ss_lib.bitpack.verify matches 0..31 run tellraw @s "[Silver Star Library] An error has occurred while running the function ss_lib:bitpack/toggle. The $(id) score must be between 0 and 30, inclusive."
execute unless score @s ss_lib.bitpack.verify matches 0..31 run return fail

$execute if score @s ss_lib.bitpack.verify matches 31 run scoreboard players operation @s $(score) *= #const.-1 value
execute if score @s ss_lib.bitpack.verify matches 31 run return fail

$function ss_lib:bitpack/dissect {score:$(score),namespace_1:"ss_lib:bitpack/verify {value:",namespace_2:"}"}

$execute unless score @s ss_lib.bitpack.verify matches -1 run scoreboard players operation @s $(score) += @s generic_b
$execute if score @s ss_lib.bitpack.verify matches -1 run scoreboard players operation @s $(score) -= @s generic_b