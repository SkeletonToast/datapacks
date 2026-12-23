execute as @a run function echoes:stats/echo_level

# ender pearl rework
execute if score $sse.gamerule.ender_pearl_scaling true matches 1 run function echoes:stats/_epr

# tact camera lock
    # scoreboard players remove @a[scores={tact_camera_lock_timer=1..}] tact_camera_lock_timer 1
    # scoreboard players add @a[scores={tact_camera_lock_timer=..-1}] tact_camera_lock_timer 1
    # scoreboard players add @a tact_camera_lock_timer 0

    # scoreboard players set @a[scores={tact_camera_lock_timer=0,input.sneak=1..}] tact_camera_lock_timer 10
    # execute as @a[scores={tact_camera_lock_timer=1..,input.sneak=..0}] run scoreboard players operation @s tact_camera_lock_timer *= #const.-1 value
    # tag @a[scores={tact_camera_lock_timer=..-1,input.sneak=1..}] add tact_camera_locked
    # tag @a[scores={tact_camera_lock_timer=1..}] remove tact_camera_locked

    # trying it again with the buffer and residual check
    tag @a[scores={input.sneak=1}] remove tact_camera_locked
    tag @a[scores={input.sneak.down=0,input.sneak.up=..5}] add tact_camera_locked