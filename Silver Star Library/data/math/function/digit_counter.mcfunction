# if this function has been run previously this tick, $math.digits.output will be positive, so the first two conditions will still trigger
$execute unless score $math generic_o matches ..-1 run scoreboard players operation $math generic_i = $(score)
    # this checks for negative values, because if it's negative, that means it's currently running
execute unless score $math generic_o matches ..-1 run scoreboard players set $math generic_o -1
    # checks to see if the function has already begun, if not, it initiates $math.digits.output
function math:absolute_value {score:"$math generic_i"}
    # gets the absolute of the INPUT value
execute if score $math generic_i matches 10.. run scoreboard players remove $math generic_o 1
    # if the input value is still at least 10, i.e. it is at least two digits, add one to the output value
    # remember that output was initialized as 1 digit, so we only increment the count of digits if it has MORE than one digit
scoreboard players operation $math generic_i /= #const.10 value
    # divide the input by 10 to reduce it and count digits

execute if score $math generic_i matches ..9 run scoreboard players operation $math generic_o *= #const.-1 value
    # inverts the output value, which is then used as a flag that we should terminate the function (since we want to reset the internal input value just to clean up a little bit)
    # the internal output score is reset in ss_lib:internal/reset_phantom_scores
execute if score $math generic_o matches 1.. run scoreboard players reset $math generic_i
execute if score $math generic_o matches 1.. run return run scoreboard players get $math generic_o
$return run function math:digit_counter {score:"$(score)"}
    # if it doesn't terminate and return early, recur

# original version, required an executing entity
    # $execute unless entity @s[scores={digit_counter=1..}] run scoreboard players operation @s generic_a = @s $(score)
    # execute unless entity @s[scores={digit_counter=1..}] run scoreboard players set @s digit_counter 1
    # execute as @s[scores={generic_a=10..}] run scoreboard players add @s digit_counter 1
    # scoreboard players operation @s[scores={generic_a=..-1}] generic_a *= #const.-1 value
    # scoreboard players operation @s generic_a /= #const.10 value

    # $scoreboard players operation @s $(output) = @s digit_counter
    # execute as @s[scores={generic_a=..9}] run scoreboard players set @s digit_counter 0
    # $execute as @s[scores={generic_a=10..}] run function math:digit_counter {input:"$(score)",output:"$(output)"}