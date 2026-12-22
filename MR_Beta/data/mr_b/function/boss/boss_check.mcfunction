# How many bosses this stage: 1, or 2 (one of each, never a repeat) from the dual wave on in endless mode.
scoreboard players set #count mr_boss_tmp 1
execute if score #mr_spawn mr_endless_mode matches 1 if score #mr_spawn mr_wave >= .boss_dual_wave mr_boss_const run scoreboard players set #count mr_boss_tmp 2
# which one comes first: 1 = The Captain, 2 = The Fallen
execute store result score #pick mr_boss_tmp run random value 1..2

# Endless bosses get tankier with every boss stage after the first (wave 5 is baseline).
scoreboard players operation #tierb mr_scale_tmp = #mr_spawn mr_wave
scoreboard players remove #tierb mr_scale_tmp 5
scoreboard players operation #tierb mr_scale_tmp /= .interval mr_boss_const
execute if score #tierb mr_scale_tmp matches ..-1 run scoreboard players set #tierb mr_scale_tmp 0
execute store result score #bhp mr_scale_tmp run data get storage mr_b:scale config.boss.hp_step
scoreboard players operation #bhp mr_scale_tmp *= #tierb mr_scale_tmp
execute store result storage mr_b:scale calc.boss_hp double 0.001 run scoreboard players get #bhp mr_scale_tmp

function mr_b:boss/boss_announcement
execute if data storage mr_b:main gamestate.run_ongoing run scoreboard players set #mr_spawn mr_wave_delay 1

execute if score #pick mr_boss_tmp matches 1 run function mr_b:boss/the_captain/captain
execute if score #pick mr_boss_tmp matches 2 run function mr_b:boss/the_fallen/fallen
execute if score #count mr_boss_tmp matches 2 if score #pick mr_boss_tmp matches 1 run function mr_b:boss/the_fallen/fallen
execute if score #count mr_boss_tmp matches 2 if score #pick mr_boss_tmp matches 2 run function mr_b:boss/the_captain/captain
