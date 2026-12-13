function homestead:days/calendar

title @a times 1t 60t 20t
scoreboard players set @a[scores={pause_actionbars=..79}] pause_actionbars 80
execute as @a[tag=!InCombat,scores={Dimension=1}] run function homestead:days/titles/dusk_monarch
function ss_lib:fetch/moon_phase

# title @a[scores={in_combat=1..}] title [""]
# title @a[scores={in_combat=1..}] subtitle ["Dusk of night ",{"score":{"name":"$day","objective":"value"}}]