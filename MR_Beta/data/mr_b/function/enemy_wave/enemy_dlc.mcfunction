execute if entity @s[scores={mr_wave_dlc=1}] store result score @s mr_wave_enemy_random run random value 1..8
execute at @s run function mr_b:enemy_wave/enemy_dlc_var