scoreboard players remove $math generic_e 1
$scoreboard players operation $(base_score) *= $math generic_b

$execute if score $math generic_e matches 1.. run function math:power/recur {base_score:"$(base_score)"}