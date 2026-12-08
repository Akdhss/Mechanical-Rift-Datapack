# warn-off-file execute-group

# Stop the countdown if no lobby spawn exists.
execute unless entity @e[name=player_spawn,limit=1,type=marker] run scoreboard players set #party_autostart mr_party_autostart -1
execute unless entity @e[name=player_spawn,limit=1,type=marker] run return 0

# Stop the countdown if a game is already starting or running.
execute if entity @e[name=player_spawn,limit=1,type=marker,tag=wave_starting] run scoreboard players set #party_autostart mr_party_autostart -1
execute if entity @e[name=player_spawn,limit=1,type=marker,tag=run_ongoing] run scoreboard players set #party_autostart mr_party_autostart -1

execute if entity @e[name=player_spawn,limit=1,type=marker,tag=wave_starting] run return 0
execute if entity @e[name=player_spawn,limit=1,type=marker,tag=run_ongoing] run return 0

# Ensure every party member has a ready_state score.
execute as @a[team=rift_party] unless score @s ready_state matches 0.. run scoreboard players set @s ready_state 0

# Require at least one party member.
execute unless entity @a[team=rift_party] run scoreboard players set #party_autostart mr_party_autostart -1
execute unless entity @a[team=rift_party] run return 0

# Cancel the countdown if anyone is not ready.
execute if entity @a[team=rift_party,scores={ready_state=..0}] if score #party_autostart mr_party_autostart matches 1..400 run tellraw @a[team=rift_party] [{"text":"[ PARTY ] ","color":"gold","bold":true},{"text":"Countdown cancelled. Someone is no longer ready.","color":"red"}]

execute if entity @a[team=rift_party,scores={ready_state=..0}] run scoreboard players set #party_autostart mr_party_autostart -1

execute if entity @a[team=rift_party,scores={ready_state=..0}] run return 0

# Everyone is ready. Start a new countdown if inactive.
execute if score #party_autostart mr_party_autostart matches ..-1 run scoreboard players set #party_autostart mr_party_autostart 401

execute if score #party_autostart mr_party_autostart matches 401 run tellraw @a[team=rift_party] [{"text":"[ PARTY ] ","color":"gold","bold":true},{"text":"Everyone is ready! Starting in 20 seconds.","color":"green"}]

# Decrease the timer.
scoreboard players remove #party_autostart mr_party_autostart 1

# Convert remaining ticks into seconds.
scoreboard players operation #party_autostart_seconds mr_party_autostart = #party_autostart mr_party_autostart
scoreboard players operation #party_autostart_seconds mr_party_autostart /= #party_autostart_twenty mr_party_autostart

# Display countdown in the actionbar.
title @a[team=rift_party] actionbar [{"text":"GAME STARTING IN ","color":"gold","bold":true},{"score":{"name":"#party_autostart_seconds","objective":"mr_party_autostart"},"color":"yellow","bold":true},{"text":"s","color":"gold"}]

# Automatically start the game when the timer reaches zero.
execute if score #party_autostart mr_party_autostart matches 0 run function mr_b:mechanics/start_game

# Reset the timer after attempting to start.
execute if score #party_autostart mr_party_autostart matches 0 run scoreboard players set #party_autostart mr_party_autostart -1
