# warn-off-file target-selector-no-type
# warn-off-file execute-group
# Runs as EVERY boss part (tag=boss), at @s. Each boss part carries mr_boss_id (its slot 1-4), and every
# command below is scoped to @s (or matched by mr_boss_id), so any number of bosses can tick at once.

scoreboard players operation #boss mr_boss_tmp = @s mr_boss_id
execute as @s[tag=!boss_invulnerable] store result score @s mr_boss_hp run data get entity @s Health

# ---------------------------------------------- bars
execute if entity @s[tag=captain,tag=!boss_invulnerable] run function mr_b:boss/the_captain/bar_tick
execute if entity @s[tag=fallen] run function mr_b:boss/the_fallen/bar_tick

# ---------------------------------------------- the captain
execute as @s[tag=captain_mount,tag=!silenced,tag=!mr_stun] run scoreboard players add @s mr_captain_cry_cd 1
execute as @s[tag=captain_mount] if score @s mr_captain_cry_cd matches 200..201 run function mr_b:boss/the_captain/captain_leap
execute as @s[tag=captain_mount] if score @s mr_captain_cry_cd matches 300.. run function mr_b:boss/the_captain/captain_cry
execute as @s[tag=captain_mount,tag=captain_leaping] unless block ~ ~-.5 ~ air run function mr_b:boss/the_captain/captain_land

execute as @s[tag=captain_mount,tag=reinforcement_ready,tag=!silenced] if score @s mr_boss_hp <= @s mr_boss_thresh run function mr_b:boss/the_captain/captain_reinforcement
execute as @s[tag=captain_rider] run function mr_b:boss/the_captain/shield

execute as @s[tag=captain_rider] as @e[type=arrow] at @s on origin if score @s mr_boss_id = #boss mr_boss_tmp if entity @s[tag=captain_rider] run function mr_b:boss/the_captain/captain_ray/ray_raycast

# ---------------------------------------------- the fallen
scoreboard players set #t mr_boss_tmp 0
execute as @s[tag=fallen,tag=!silenced,tag=!mr_stun] store success score #t mr_boss_tmp on target if entity @s[team=rift_party]
execute if score #t mr_boss_tmp matches 1 run scoreboard players add @s mr_fallen_skill_cd 1
scoreboard players set #t mr_boss_tmp 0
execute as @s[tag=fallen,nbt={HurtTime:9s},tag=!silenced,tag=!mr_stun] store success score #t mr_boss_tmp on attacker if entity @s[team=rift_party]
execute if score #t mr_boss_tmp matches 1 run scoreboard players add @s mr_fallen_skill_cd 30

execute as @s[type=wither_skeleton,tag=fallen,nbt={HurtTime:9s},tag=!collapsing] at @s run function mr_b:boss/the_fallen/sfx/hurt

execute as @s[type=wither_skeleton,tag=fallen,tag=!collapsing,tag=!silenced,tag=!mr_stun] if score @s mr_fallen_skill_cd matches 200.. run function mr_b:boss/the_fallen/fallen_skill
execute as @s[tag=fallen] at @s run tp facing ~ ~ ~ facing entity @n[tag=fs_target] eyes
execute as @s[type=wither_skeleton,tag=fallen_wind] if score @s mr_fallen_skill_wind matches 20.. run function mr_b:boss/the_fallen/fallen_fs_raycast

execute as @s[type=wither_skeleton,tag=fallen_wind_sl] if score @s mr_fallen_skill_wind matches 15.. at @s run function mr_b:boss/the_fallen/fallen_sl_effect
execute as @s[type=wither_skeleton,tag=fallen_wind_sl] if score @s mr_fallen_skill_wind matches ..15 at @s run function mr_b:vfx/fallen_slash_indicator
scoreboard players add @s[type=wither_skeleton,tag=fallen_wind] mr_fallen_skill_wind 1
scoreboard players add @s[type=wither_skeleton,tag=fallen_wind_sl] mr_fallen_skill_wind 1
execute as @s[type=wither_skeleton,tag=fallen,tag=!dodge_ready] run scoreboard players add @s mr_fallen_dodge_cd 1
execute as @s[type=wither_skeleton,tag=fallen,tag=!dodge_ready,tag=collapse_ready] if score @s mr_fallen_dodge_cd matches 200.. run tag @s add dodge_ready
execute as @s[type=wither_skeleton,tag=fallen,tag=!dodge_ready,tag=!collapse_ready] if score @s mr_fallen_dodge_cd matches 100.. run tag @s add dodge_ready

# dodge an incoming player arrow
scoreboard players set #t mr_boss_tmp 0
execute as @s[tag=fallen,tag=dodge_ready,tag=!collapsing,tag=!silenced,tag=!mr_stun,type=wither_skeleton] at @s as @e[distance=..5,tag=!arrow_incoming,type=arrow] at @s if block ~ ~-.3 ~ air on origin if entity @s[team=rift_party] run scoreboard players set #t mr_boss_tmp 1
execute if score #t mr_boss_tmp matches 1 as @s[tag=dodge_ready] at @s run function mr_b:boss/the_fallen/fallen_dodge_skill

# back-dash when hit in melee
scoreboard players set #t mr_boss_tmp 0
execute as @s[tag=fallen,tag=!collapse_ready,tag=dodge_ready,tag=!collapsing,tag=!silenced,tag=!mr_stun,nbt={HurtTime:9s},type=wither_skeleton] at @s store success score #t mr_boss_tmp on attacker if entity @e[distance=..5,team=rift_party]
execute if score #t mr_boss_tmp matches 1 run tag @s add fallen_backdash

execute as @s[type=wither_skeleton,tag=fallen_backdash] at @s run function mr_b:boss/the_fallen/fallen_dodge_skill

execute as @s[type=wither_skeleton,tag=fallen,tag=collapse_ready,tag=!spawning] at @s if score @s mr_boss_hp <= @s mr_boss_thresh run function mr_b:boss/the_fallen/fallen_collapse

execute as @s[type=wither_skeleton,tag=fallen] if score @s mr_fallen_dodge_cd matches ..10 run particle trial_spawner_detection ~ ~1.25 ~ .3 .5 .3 0 20
execute as @s[type=wither_skeleton,tag=fallen] if score @s mr_fallen_dodge_cd matches ..10 run particle cloud ~ ~.25 ~ .1 .2 .1 0 10

execute as @s[type=wither_skeleton,tag=fallen,tag=dodge_ready] at @s run particle electric_spark ~ ~1.25 ~ .3 .5 .3 0 2

execute as @s[type=wither_skeleton,tag=fallen,tag=collapsing] at @s if score @s mr_fallen_collapse_cd matches ..3 run particle minecraft:ominous_spawning ~ ~1 ~ 0.1 .5 0.1 1 25
execute as @s[type=wither_skeleton,tag=fallen,tag=collapsing] at @s if score @s mr_fallen_collapse_cd matches ..3 run particle minecraft:scrape ~ ~1 ~ 0.2 .5 0.2 1 5
