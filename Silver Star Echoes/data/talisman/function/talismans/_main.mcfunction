$scoreboard players add @a talisman.active_talismans.$(value) 0

# pre talismans
    # bank 1
    execute as @a run attribute @s attack_speed modifier remove talisman.1.9.attack_speed

    execute as @a run attribute @s gravity modifier remove talisman.1.18.gravity
    execute as @a run attribute @s knockback_resistance modifier remove talisman.1.18.knockback_resistance

    execute as @a[scores={talisman.1.27.damage_timer=0}] run attribute @s attack_speed modifier remove talisman.1.27.attack_speed
    scoreboard players remove @a[scores={talisman.1.27.damage_timer=0..}] talisman.1.27.damage_timer 1

$execute as @a unless score @s talisman.active_talismans.$(value) matches 0 run function ss_lib:bitpack/dissect {score:talisman.active_talismans.$(value),namespace_1:"talisman:talismans/bank_$(value)/_id_",namespace_2:""}

# post talismans
    # bank 1
    scoreboard players remove @a[scores={talisman.1.9.damage_timer=1..}] talisman.1.9.damage_timer 1

# $execute as @a[scores={talisman.$(value).equipped=1}] run function talisman:talismans/id/$(value)