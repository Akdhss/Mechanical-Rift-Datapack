execute unless entity @e[name=player_spawn,limit=1,type=marker] run tellraw @a [{text:"No valid spawn exists!",bold:true,color:"dark_red"}]
execute unless entity @e[name=player_spawn,limit=1,type=marker] run return fail

execute if data storage mr_b:main gamestate.wave_starting run tellraw @a [{text:"Game ongoing!",bold:true,color:"dark_red"}]
execute if data storage mr_b:main gamestate.run_ongoing run tellraw @a [{text:"Game ongoing!",bold:true,color:"dark_red"}]
execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail

execute unless score #mr_spawn mr_player_count matches 1.. run tellraw @a [{text:"No party registered!",bold:true,color:"dark_red"}]
execute unless score #mr_spawn mr_player_count matches 1.. run return fail

execute if entity @a[team=rift_party,scores={ready_state=0}] run say Players not ready!
execute if entity @a[team=rift_party,scores={ready_state=0}] run tellraw @a {selector:"@a[team=rift_party,scores={ready_state=0}]"}
execute if entity @a[team=rift_party,scores={ready_state=0}] run return fail
kill @e[tag=wave_mob]

execute as @a[team=rift_party] run function mr_b:general/lobby_menu/menu_off


execute if entity @a[team=rift_party] if score @s ready_state matches 1 run say Game Starting!
tellraw @a {text:"----------------------------------------",bold:true,color:"dark_green"}
tellraw @a {text:"",bold:true,color:"dark_green"}

tellraw @a {text:"-- Game Starting --",bold:true,color:"white"}

tellraw @a {text:"",bold:true,color:"dark_green"}

execute if score #mr_spawn mr_difficulty matches 1 run tellraw @a [{text:"Difficulty: ",bold:true,color:"gray"},{text:"Easy",bold:true,color:"green"}]
execute if score #mr_spawn mr_difficulty matches 2 run tellraw @a [{text:"Difficulty: ",bold:true,color:"gray"},{text:"Normal",bold:true,color:"gold"}]
execute if score #mr_spawn mr_difficulty matches 3 run tellraw @a [{text:"Difficulty: ",bold:true,color:"gray"},{text:"Hard",bold:true,color:"red"}]
execute if score #mr_spawn mr_difficulty matches 4 run tellraw @a [{text:"Difficulty: ",bold:true,color:"gray"},{text:"Lunatic",bold:true,color:"dark_red"}]

execute unless score #mr_spawn mr_wave_dlc matches 1.. run tellraw @a [{text:"DLC: ",bold:true,color:"gray"},{text:"None",bold:true,color:"gold"}]
execute if score #mr_spawn mr_wave_dlc matches 1 run tellraw @a [{text:"DLC: ",bold:true,color:"gray"},{text:"Nether Waste",bold:true,color:"dark_red"}]
execute if score #mr_spawn mr_wave_dlc matches 2 run tellraw @a [{text:"DLC: ",bold:true,color:"gray"},{text:"Traitor",bold:true,color:"#06576b"}]

execute if score #mr_spawn mr_endless_mode matches 1 run tellraw @a [{text:"Mode: ",bold:true,color:"gray"},{text:"Endless",bold:true,color:"gold"}]

tellraw @a [{text:"Players: ",bold:true,color:"gray"},{selector:"@a[team=rift_party,scores={ready_state=1}]"}]

tellraw @a [{text:"Risk [ ",bold:true,color:"gray"},{"score":{"name":"#mr_spawn","objective":"mr_risk_score"},color:"dark_red"},{text:" ]",bold:true,color:"gray"},]
tellraw @a {text:"",bold:true,color:"dark_green"}

tellraw @a {text:"----------------------------------------",bold:true,color:"dark_green"}

data modify storage mr_b:main gamestate.wave_starting set value 1b
tag @a remove party_dead
tag @a remove lily_consumed
scoreboard players reset @a player_death
execute as @a run function mr_b:enchant/armor/chestplate/overtime/overtime_expire
execute as @e[name=player_spawn,limit=1,type=marker] run scoreboard players reset #mr_spawn mr_event_time











summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_game_start","mr_timer_unset"]}
execute as @e[tag=mr_timer_game_start,tag=mr_timer_unset] run scoreboard players set @s mr_timer 90
tag @e[tag=mr_timer_game_start,tag=mr_timer_unset] remove mr_timer_unset
