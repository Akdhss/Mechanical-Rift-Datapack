execute if score #mr_spawn mr_wave matches 1.. run scoreboard players remove #mr_spawn mr_wave 2
execute if score #mr_spawn mr_wave matches ..0 run scoreboard players set #mr_spawn mr_wave 0

function mr_b:general/admin/end_wave

scoreboard players set #mr_spawn mr_wave_delay 1
