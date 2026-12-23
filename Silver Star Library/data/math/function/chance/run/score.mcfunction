$scoreboard players set #const.$(max_value) value $(max_value)

$return run function math:chance/internal/score {run:"$(run)",score:"$(score)",max_score:"#const.$(max_value) value"}