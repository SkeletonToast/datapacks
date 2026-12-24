# duelist twin gloves

scoreboard players set @s[tag=talisman.1.27.swap] talisman.1.27.damage_timer 20
execute if entity @s[tag=talisman.1.27.swap] if function ss_lib:swap_hands run attribute @s attack_speed modifier add talisman.1.27.attack_speed 0.5 add_multiplied_total
tag @s[scores={DamageDealt=0}] remove talisman.1.27.swap
tag @s[scores={DamageDealt=1..}] add talisman.1.27.swap