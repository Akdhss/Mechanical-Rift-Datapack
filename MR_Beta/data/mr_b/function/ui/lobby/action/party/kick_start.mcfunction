# Snapshot the party size and open a 30-second vote.
scoreboard players set #party_kick_active mr_party_kick_count 1
scoreboard players set #party_kick_yes mr_party_kick_count 0
scoreboard players set #party_kick_total mr_party_kick_count 0
scoreboard players set #party_kick_two mr_party_kick_count 2
scoreboard players set #party_kick_timer mr_party_kick_timer 600
scoreboard players reset @a[team=rift_party] mr_party_kick_voted
scoreboard players set @a[team=rift_party,tag=party_kick_target] mr_party_kick_voted 1

execute as @a[team=rift_party] run scoreboard players add #party_kick_total mr_party_kick_count 1

tellraw @a[team=rift_party,tag=!party_kick_target] ["",{"text":"\n"},{"text":"   ---------------------------"},]

tellraw @a[team=rift_party,tag=!party_kick_target] ["",{"text":"\n"},{"text":"[ PARTY VOTE ] ","color":"gold","bold":true},{"text":"Vote to kick "},{"selector":"@a[tag=party_kick_target,limit=1]"},{"text":" from the party."},{"text":"\n"},{"text":"\n"},{"text":"[ YES ]","color":"green","bold":true,"click_event":{"action":"run_command","command":"trigger mr_party_kick_vote set 1"}},{"text":"     "},{"text":"[ NO ]","color":"red","bold":true,"click_event":{"action":"run_command","command":"trigger mr_party_kick_vote set 2"}},{"text":"\n"},{"text":"\n"},{"text":"One vote per player. The target cannot vote."},{"text":"\n"}]
tellraw @a[team=rift_party,tag=!party_kick_target] ["",{"text":""},{"text":"   ---------------------------"}]

tellraw @a[tag=party_kick_target] ["",{"text":"[ KICK VOTE ] ","color":"red","bold":true},{"text":"A vote has been started to remove you from the party."}]


