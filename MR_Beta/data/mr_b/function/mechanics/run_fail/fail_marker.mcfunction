scoreboard players reset @s mr_enemy_count
scoreboard players reset #mr_spawn mr_enemy_spawn
scoreboard players reset #mr_spawn mr_wave
scoreboard players reset #mr_spawn mr_wave_count
scoreboard players reset #mr_spawn mr_event_time
scoreboard players reset #mr_spawn mr_wave_delay
data remove storage mr_b:main gamestate.run_ongoing
data remove storage mr_b:main gamestate.pregame_prep
data remove storage mr_b:main gamestate.wave_starting
data remove storage mr_b:main gamestate.run_fail_end
function mr_b:boss/bar/clear
bossbar remove wave_progress
bossbar remove wave_delay
function mr_b:objective/obj_clear

