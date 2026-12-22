# Computes this wave's scaling from mr_b:scale config. Run (once per wave) from wave_scale.
# Waves 1-5 read their curve entry, later waves add the flat step once per wave past 5.
scoreboard players operation #idx mr_scale_tmp = #mr_spawn mr_wave
scoreboard players operation #extra mr_scale_tmp = #mr_spawn mr_wave
scoreboard players remove #extra mr_scale_tmp 5
execute if score #extra mr_scale_tmp matches ..-1 run scoreboard players set #extra mr_scale_tmp 0
execute if score #idx mr_scale_tmp matches 6.. run scoreboard players set #idx mr_scale_tmp 5
scoreboard players remove #idx mr_scale_tmp 1
execute if score #idx mr_scale_tmp matches ..-1 run scoreboard players set #idx mr_scale_tmp 0
execute store result storage mr_b:scale calc.d int 1 run scoreboard players get #mr_spawn mr_difficulty
execute store result storage mr_b:scale calc.i int 1 run scoreboard players get #idx mr_scale_tmp
function mr_b:enemy_wave/scale/calc_m with storage mr_b:scale calc

# flat stacking per wave
scoreboard players operation #hp_step mr_scale_tmp *= #extra mr_scale_tmp
scoreboard players operation #hp mr_scale_tmp += #hp_step mr_scale_tmp
scoreboard players operation #cnt_step mr_scale_tmp *= #extra mr_scale_tmp
scoreboard players operation #cnt mr_scale_tmp += #cnt_step mr_scale_tmp
scoreboard players operation #spd mr_scale_tmp = #spd_step mr_scale_tmp
scoreboard players operation #spd mr_scale_tmp *= #extra mr_scale_tmp
scoreboard players operation #spd mr_scale_tmp < #spd_cap mr_scale_tmp

execute store result storage mr_b:scale calc.hp double 0.001 run scoreboard players get #hp mr_scale_tmp
execute store result storage mr_b:scale calc.speed double 0.001 run scoreboard players get #spd mr_scale_tmp
scoreboard players operation #mr_spawn mr_wave_enemy = #cnt mr_scale_tmp

# events get faster every 5th wave: tier = (wave - 1) / 5
scoreboard players operation #tier mr_scale_tmp = #mr_spawn mr_wave
scoreboard players remove #tier mr_scale_tmp 1
execute if score #tier mr_scale_tmp matches ..-1 run scoreboard players set #tier mr_scale_tmp 0
scoreboard players operation #tier mr_scale_tmp /= .interval mr_boss_const
execute store result score #ev mr_scale_tmp run data get storage mr_b:scale config.event.base
execute store result score #ev_step mr_scale_tmp run data get storage mr_b:scale config.event.step
execute store result score #ev_min mr_scale_tmp run data get storage mr_b:scale config.event.min
scoreboard players operation #ev_step mr_scale_tmp *= #tier mr_scale_tmp
scoreboard players operation #ev mr_scale_tmp -= #ev_step mr_scale_tmp
scoreboard players operation #ev mr_scale_tmp > #ev_min mr_scale_tmp
scoreboard players operation #mr_spawn mr_event_threshold = #ev mr_scale_tmp
