# failure conditions
    execute unless score $sse.gamerule.monarch_mode true matches 1 as @s[scores={input.forward=1..,input.backward=1..}] run return fail
    execute unless score $sse.gamerule.monarch_mode true matches 1 as @s[scores={input.left=1..,input.right=1..}] run return fail

    title @s[scores={encumbrance_unadjusted=30..}] actionbar {text:"!! You are too encumbered to move any faster. !!",color:"red"}
    scoreboard players set @s[scores={encumbrance_unadjusted=30..}] pause_actionbars 40
    execute if score @s encumbrance_unadjusted matches 30.. run return fail

    execute if score @s SprintTime matches ..0 if score @s StrafeTime matches ..0 run return fail

    title @s[scores={temp_dangerous=8..,OnGround=1}] actionbar {text:"!! Your body temperature is too high. You cannot move any faster. !!",color:"red"}
    title @s[scores={temp_dangerous=..-8,OnGround=1}] actionbar {text:"!! Your body temperature is too low. You cannot move any faster. !!",color:"red"}
    execute unless score @s temp_dangerous matches -7..7 run scoreboard players set @s pause_actionbars 40
    execute unless score @s temp_dangerous matches -7..7 run return fail

# super sprinting
    scoreboard players operation @s generic_c = @s SuperSprintTime
        scoreboard players operation @s generic_c *= @s smooth_sprint_multiplier

    execute if score @s sse.gamerule.smooth_sprinting matches 1 if score @s generic_c < @s generic_attribute run scoreboard players operation @s generic_attribute += @s generic_c
    execute if score @s sse.gamerule.smooth_sprinting matches 1 if score @s generic_c >= @s generic_attribute run scoreboard players operation @s generic_attribute += @s generic_attribute
    execute if score @s sse.gamerule.smooth_sprinting matches 0 run scoreboard players operation @s generic_attribute += @s generic_attribute

# surge sprinting
    tag @s[scores={Dexterity=70..}] add SurgeSprintEligible
    tag @s[scores={Dexterity=30..},predicate=!ss_lib:is/swimming] add SurgeSprintEligible
    tag @s[scores={sse.Physique=50..},predicate=!ss_lib:is/swimming] add SurgeSprintEligible
    tag @s[scores={EchoLevel=80..},predicate=!ss_lib:is/swimming] add SurgeSprintEligible
    tag @s[scores={SurgeSprintThreshold=-1}] remove SurgeSprintEligible

    # ineligibility
    execute if score $sse.gamerule.surge_sprinting true matches 0 run tag @s remove SurgeSprintEligible

    execute as @s[tag=!SurgeSprintEligible] run scoreboard players operation @s generic_s = @s SurgeSprintThreshold
        execute as @s[tag=!SurgeSprintEligible] run scoreboard players operation @s generic_s /= #const.2 value
    execute as @s[tag=!SurgeSprintEligible] if score @s SuperSprintTime > @s generic_s run scoreboard players operation @s SuperSprintTime = @s generic_s

    execute as @s[tag=SurgeSprintEligible,scores={OnGround=1}] if score @s SuperSprintTime = @s SurgeSprintThreshold at @s anchored eyes positioned ^ ^ ^ run playsound entity.breeze.wind_burst master @s ~ ~ ~ 0.3 0.7
    execute as @s[tag=SurgeSprintEligible,scores={OnGround=1}] if score @s SuperSprintTime = @s SurgeSprintThreshold at @s anchored eyes positioned ^ ^ ^ run playsound entity.player.splash.high_speed master @s ~ ~ ~ 0.3 0.7
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime = @s SurgeSprintThreshold at @s anchored eyes positioned ^ ^ ^ run particle explosion_emitter
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime = @s SurgeSprintThreshold at @s anchored eyes run particle explosion_emitter ^ ^ ^5 0 0 0 0 1 normal @s
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime >= @s SurgeSprintThreshold run function ss_lib:interval/global {interval:10,run:"xp add @s -1 points"}
    # scoreboard players add @s[tag=SurgeSprintEligible] generic_attribute 50

    # scoreboard players operation @s[tag=SurgeSprintEligible] generic_attribute += @s sse.Physique
    execute if score @s SuperSprintTime >= @s SurgeSprintThreshold run scoreboard players operation @s[tag=SurgeSprintEligible] generic_attribute += @s sse.Physique

    scoreboard players operation @s generic_c = @s SuperSprintTime
        scoreboard players operation @s generic_c -= $sse.super_sprint.threshold_default value
    #     scoreboard players operation @s generic_c *= @s smooth_sprint_multiplier
    # execute if score @s SuperSprintTime >= @s SurgeSprintThreshold as @s[scores={Dexterity=70..},tag=SurgeSprintEligible] run scoreboard players operation @s generic_attribute += @s generic_c
        # funny infinite acceleration
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime >= @s SurgeSprintThreshold if score @s sse.gamerule.smooth_sprinting matches 0 if score @s SuperSprintTime < @s sse.Physique run scoreboard players operation @s SuperSprintTime = @s sse.Physique
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime >= @s SurgeSprintThreshold if score @s sse.gamerule.smooth_sprinting matches 0 run scoreboard players operation @s generic_attribute += @s sse.Physique
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime >= @s SurgeSprintThreshold if score @s sse.gamerule.smooth_sprinting matches 1 if score @s generic_c < @s sse.Physique run scoreboard players operation @s generic_attribute += @s generic_c
    execute as @s[tag=SurgeSprintEligible] if score @s SuperSprintTime >= @s SurgeSprintThreshold if score @s sse.gamerule.smooth_sprinting matches 1 if score @s generic_c >= @s sse.Physique run scoreboard players operation @s generic_attribute += @s sse.Physique

# super jumping
    execute if score @s SuperSprintTime >= @s SurgeSprintThreshold run tag @s[tag=SurgeSprintEligible,scores={Dexterity=70..,OnGround=1}] add SurgeJumpEligible
    tag @s[predicate=ss_lib:is/swimming] remove SurgeJumpEligible
    execute unless score $sse.gamerule.monarch_mode true matches 1 run tag @s remove SurgeJumpEligible
    execute as @s[tag=SurgeJumpEligible,scores={input.jump=1..}] run scoreboard players operation @s SuperSprintTime = @s SurgeSprintThreshold
        execute as @s[tag=SurgeJumpEligible,scores={input.jump=1..}] run scoreboard players operation @s SuperSprintTime /= #const.2 value
    execute as @s[tag=SurgeJumpEligible,scores={input.jump=1..}] run scoreboard players set $strength player_motion.api.launch 10000
    execute as @s[tag=SurgeJumpEligible,scores={input.jump=1..}] at @s anchored eyes run function player_motion:api/launch_looking
    tag @s[scores={input.jump=1..}] remove SurgeJumpEligible
    tag @s[scores={OnGround=0}] remove SurgeJumpEligible

# hunger
    # out of combat
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=40..},tag=InCombat] hunger 1 4 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=30..39},tag=InCombat] hunger 1 9 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=20..29},tag=InCombat] hunger 1 14 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=10..19},tag=InCombat] hunger 1 19 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=..9},tag=InCombat] hunger 1 24 true

    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=40..},tag=InCombat] hunger 1 4 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=30..39},tag=InCombat] hunger 1 9 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=20..29},tag=InCombat] hunger 1 14 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=10..19},tag=InCombat] hunger 1 19 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=..9},tag=InCombat] hunger 1 24 true

    # in combat
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=50..},tag=InCombat] hunger 1 4 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=40..49},tag=InCombat] hunger 1 9 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=30..39},tag=InCombat] hunger 1 14 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=20..29},tag=InCombat] hunger 1 19 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=10..19},tag=InCombat] hunger 1 24 true
    effect give @s[tag=!SurgeSprintEligible,scores={OnGround=1,Dexterity=..09},tag=InCombat] hunger 1 29 true

    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=50..},tag=InCombat] hunger 1 4 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=40..49},tag=InCombat] hunger 1 9 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=30..39},tag=InCombat] hunger 1 14 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=20..29},tag=InCombat] hunger 1 19 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=10..19},tag=InCombat] hunger 1 24 true
    execute unless score @s SuperSprintTime >= @s SurgeSprintThreshold run effect give @s[tag=SurgeSprintEligible,scores={OnGround=1,Dexterity=..09},tag=InCombat] hunger 1 29 true

# score updating
scoreboard players add @s[scores={OnGround=1}] SuperSprintTime 1
scoreboard players add @s[scores={Dexterity=70..,OnGround=0,InWater=1..}] SuperSprintTime 1
execute if score @s SprintTime <= @s SuperSprintTime run scoreboard players operation @s SprintTime = @s SuperSprintTime
tag @s add SuperSprinting

execute unless predicate ss_lib:is/swimming run function echoes:stats/movement/particles {condition:"OnGround=1"}
function ss_lib:fetch/in_water {s:"@s[scores={Dexterity=70..,OnGround=0}]"}
execute as @s[scores={Dexterity=70..,OnGround=0}] run function echoes:stats/movement/particles {condition:"InWater=1.."}