$scoreboard players operation $math generic_a = $(score)
$scoreboard players operation $math generic_b = $(round)
scoreboard players operation $math generic_a %= $math generic_b
scoreboard players operation $math generic_c = $math generic_b
    scoreboard players add $math generic_c 1
        # this is here so that it effectively rounds correctly instead of just flooring
    scoreboard players operation $math generic_c /= #const.2 value

# round up
execute if score $math generic_a >= $math generic_c run scoreboard players operation $math generic_b -= $math generic_a
$execute if score $math generic_a >= $math generic_c run scoreboard players operation $(score) += $math generic_b

# round down
$execute if score $math generic_a < $math generic_c run scoreboard players operation $(score) -= $math generic_a