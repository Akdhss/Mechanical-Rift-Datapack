# Bosses spawn on waves 5, 10, 15, 20, 25, etc.
# Called when the countdown reaches 999, after mr_wave has advanced.
execute unless score #mr_spawn mr_wave matches 5.. run return fail
scoreboard players operation #mr_spawn mr_boss_tmp = #mr_spawn mr_wave
scoreboard players remove #mr_spawn mr_boss_tmp 5
scoreboard players operation #mr_spawn mr_boss_tmp %= .interval mr_boss_const
execute unless score #mr_spawn mr_boss_tmp matches 0 run return fail
function mr_b:boss/boss_check
