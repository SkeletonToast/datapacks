# cerulean court
scoreboard players set @a[team=vestige] sse.oath 0
scoreboard players set @a[team=cerulean_court] sse.oath 0
scoreboard players set @a[team=cerulean_sentinel] sse.oath 0

    # court - all around buffs
    scoreboard players add @a[scores={sse.oath=0}] Strength 1
    scoreboard players add @a[scores={sse.oath=0}] Dexterity 1
    scoreboard players add @a[scores={sse.oath=0}] Resolve 1
    scoreboard players add @a[scores={sse.oath=0}] Vitality 1
    scoreboard players add @a[scores={sse.oath=0}] Mind 1
    scoreboard players add @a[scores={sse.oath=0}] Tact 1
    scoreboard players add @a[scores={sse.oath=0}] Soul 1

# haligsect
scoreboard players set @a[team=haligsundr] sse.oath 1
scoreboard players set @a[team=ritesmaiden] sse.oath 1
execute as @a[team=ritesmaiden] unless score @s character.gender matches 1 run team join haligsundr

    # haligsect - big mind buff, better health regen
    scoreboard players add @a[scores={sse.oath=1}] Mind 5
    execute as @a[scores={sse.oath=1}] if score @s aegis_amplifier >= @s aegis_amplifier_max run scoreboard players operation @s aegis_timer_max /= #const.2 value
    # also add something about attacking an undead enemy gives you a damage boost or something

# ichor imperya
scoreboard players set @a[team=imperyal] sse.oath 2
scoreboard players set @a[team=inquisitor] sse.oath 2
scoreboard players set @a[team=praetor] sse.oath 2

    # ichor imperya - resistance to ichor damage (in echoes player post function)

# angel hunters
scoreboard players set @a[team=red_gold] sse.oath 3
    # heals damage when attacking someone's aegis
    execute as @a[scores={sse.oath=3}] if score @s aegis_amplifier >= @s aegis_amplifier_max run scoreboard players add @s Vitality 10

scoreboard players set @a[team=black_gold] sse.oath 4
    # taking ichor damage heals regular damage

# overgrowth
scoreboard players set @a[team=lonwood] sse.oath 5
scoreboard players set @a[team=arborknight] sse.oath 5
scoreboard players set @a[team=kestrel] sse.oath 5

    # overgrowth - better resolve and vitality
    scoreboard players add @a[scores={sse.oath=5}] Fortitude 5
    scoreboard players add @a[scores={sse.oath=5}] Resolve 4
    scoreboard players add @a[scores={sse.oath=5}] Vitality 3
    execute as @a[scores={sse.oath=5}] unless entity @s[team=lonwood] run scoreboard players operation @s Tenacity *= #const.2 value

# arcanists
scoreboard players set @a[team=arcanist] sse.oath 6

    # arcanists - tact
    scoreboard players add @a[scores={sse.oath=6}] Tact 5

# rasaya
scoreboard players set @a[team=queenshriven] sse.oath 7
scoreboard players set @a[team=ardent] sse.oath 7

    # rasaya: extra aegis
    scoreboard players add @a[scores={sse.oath=7}] aegis_amplifier_max 1
    scoreboard players add @a[team=ardent] aegis_amplifier_max 1

# students
scoreboard players set @a[team=student_artist] sse.oath 8
scoreboard players set @a[team=student_entropy] sse.oath 8
scoreboard players set @a[team=student_stellography] sse.oath 8
scoreboard players set @a[team=student_vital] sse.oath 8
scoreboard players set @a[team=student_scribe] sse.oath 8

    # students
    scoreboard players add @a[scores={sse.oath=8}] Strength 1
    scoreboard players add @a[scores={sse.oath=8}] Dexterity 1
    scoreboard players add @a[scores={sse.oath=8}] Resolve 1
    scoreboard players add @a[scores={sse.oath=8}] Vitality 1
    scoreboard players add @a[scores={sse.oath=8}] Tact 1
    scoreboard players add @a[scores={sse.oath=8}] Mind 1
    scoreboard players add @a[scores={sse.oath=8}] Soul 1
    scoreboard players add @a[team=student_artist] Dexterity 1
    scoreboard players add @a[team=student_artist] Soul 1
    scoreboard players add @a[team=student_entropy] Strength 1
    scoreboard players add @a[team=student_entropy] Mind 1
    scoreboard players add @a[team=student_stellography] Soul 1
    scoreboard players add @a[team=student_stellography] Mind 1
    scoreboard players add @a[team=student_vital] Vitality 1
    scoreboard players add @a[team=student_vital] Resolve 1
    scoreboard players add @a[team=student_scribe] xp_cap 10

# ashengard
scoreboard players set @a[team=ashengard] sse.oath 9
scoreboard players set @a[team=revenant] sse.oath 9
    # something related to revenancy?
    scoreboard players operation @a[scores={sse.oath=9}] sse.respawn.retention_level *= #const.2 value

# entertainers
scoreboard players set @a[team=entertainer] sse.oath 10
    # rallying is more effective
    scoreboard players operation @a[scores={sse.oath=10}] sse.Charm *= #const.2 value

# orderkeepers
scoreboard players set @a[team=orderkeeper] sse.oath 11
    # get extra money in their stipend (already in stipend function)

# cindersworn
scoreboard players set @a[team=firekeeper] sse.oath 12
scoreboard players set @a[team=kindled_knight] sse.oath 12

    execute as @a[scores={sse.oath=12,Health=..4}] unless entity @s[team=elkwyn] run effect give @s fire_resistance 1 0 true
    function ss_lib:fetch/fire {s:"@a[team=kindled_knight]"}
    execute as @a run attribute @s burning_time modifier remove oath.kindled_knight.burning_time
    execute as @a[team=kindled_knight,scores={Health=..4}] run attribute @s burning_time modifier add oath.kindled_knight.burning_time 1 add_multiplied_total
    execute as @a[team=kindled_knight,scores={Fire=1..100}] run scoreboard players operation @s proficiency_soul += @s Fire
    scoreboard players add @a[team=kindled_knight,scores={Fire=101..}] proficiency_soul 100

# elkwyn
scoreboard players set @a[team=elkwyn] sse.oath 12

    scoreboard players add @a[team=elkwyn] gun_base_damage 2000

# draese
scoreboard players set @a[team=draesir_ferina] sse.oath 2
scoreboard players set @a[team=draesir_ordonna] sse.oath 13
scoreboard players set @a[team=draesir_phaera] sse.oath 14

    scoreboard players remove @a[team=draesir_ferina] ichor_damage 10
    execute as @a[team=draesir_ordonna] run function talisman:talismans/bank_1/_id_10
    scoreboard players add @a[team=draesir_phaera] sse.Physique 10
    scoreboard players add @a[team=draesir_phaera] encumbrance_reduction 10

# proscripts
scoreboard players set @a[team=proscript] sse.oath 15
    # some kind of effects based on being solo
    # or something near death

# havoc
scoreboard players set @a[team=havoc] sse.oath 16

# nightbrands
scoreboard players set @a[team=nightbrand] sse.oath 17
    # night based buffs sure

# other
scoreboard players set @a[team=silverseeker] sse.oath 18
scoreboard players set @a[team=nightjar] sse.oath 19
scoreboard players set @a[team=heron] sse.oath 20