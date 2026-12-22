# Runs as the player_spawn marker once the last boss is gone.
title @a title [{"text":"-- Boss Has Fallen --","bold":true,"color":"gold"}]
function mr_b:boss/bar/clear
# Endless mode: short breather before the next wave instead of starting it instantly.
execute if score #mr_spawn mr_endless_mode matches 1 if data storage mr_b:main gamestate.run_ongoing run scoreboard players set #mr_spawn mr_wave_delay 400
