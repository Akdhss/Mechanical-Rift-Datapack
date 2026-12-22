bossbar add wave_progress [{"text":"Wave Progress","bold":true,"color":"dark_red"}]
bossbar set minecraft:wave_progress color red

#execute at @s run spreadplayers ~ ~ 2 2 under 250 false @a[team=rift_party,scores={ready_state=1}]

execute at @s as @a[team=rift_party,scores={ready_state=1}] run function mr_b:mechanics/player/spawn/start


scoreboard players set #mr_spawn mr_wave_delay 3000
data modify storage mr_b:main gamestate.pregame_prep set value 1b
scoreboard players set @a[team=rift_party] mr_prep_vote_state 0
scoreboard players set #mr_spawn mr_wave_count 1
scoreboard players reset #mr_spawn mr_enemy_endless_time
data remove storage mr_b:main gamestate.wave_finished
execute store result score #mr_spawn mr_player_count if entity @a[team=rift_party,scores={ready_state=1}]

bossbar add wave_delay [{"text":"Time until next wave:","bold":true,"color":"#00DB9A"}]
execute store result bossbar wave_delay max run scoreboard players get #mr_spawn mr_wave_delay
bossbar set wave_delay color blue
bossbar set wave_delay players @a[team=rift_party]

scoreboard players enable @a[team=rift_party] mr_prep_start_vote
tellraw @a[team=rift_party] ["",{"text":"","color":"gold","bold":true}]
tellraw @a[team=rift_party] ["",{"text":"[ PREP PHASE ] ","color":"gold","bold":true},{"text":"Vote to skip the remaining preparation time and start the first wave early: "},{"text":"[ SKIP? ]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger mr_prep_start_vote set 1"}},{"text":"\n"},{"text":"At least half the party must vote YES. One vote per player." ,"color":"gray"}]
tellraw @a[team=rift_party] ["",{"text":"","color":"gold","bold":true}]

execute as @a[team=rift_party] if score @s ready_state matches 1 run function mr_b:mechanics/game_start_player

team modify rift_enemy color dark_red
team modify rift_party friendlyFire false


