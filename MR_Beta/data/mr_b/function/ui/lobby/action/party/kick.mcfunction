execute if score @e[name=player_spawn,limit=1,distance=0..] mr_team_max matches 1 run return run function mr_b:ui/lobby/action/party/kick_fail_solo

# Prevent starting another vote while one is active.
execute if score #party_kick_active mr_party_kick_count matches 1 run tellraw @s [{text:"-- A kick vote is already in progress. --",color:"red"}]
execute if score #party_kick_active mr_party_kick_count matches 1 run return fail

# Check that the initiator belongs to the party.
execute unless entity @s[team=rift_party] run return fail

# Clear previous selection data.
tag @a remove party_kick_candidate
tag @a remove party_kick_selectable
tag @a remove party_kick_target
scoreboard players reset @a mr_party_kick_queue

# Display selection instructions.
tellraw @s ["",{"text":"   ---------------------------"},{"text":"\n"},{"text":"   Select a party member to vote against."},{"text":"\n"}]

# Enable target selection.
scoreboard players enable @s mr_party_kick_target
tag @s add party_kick_menu

# Mark party members as candidates.
tag @a[team=rift_party] add party_kick_candidate

# Exclude the initiator.
tag @s remove party_kick_candidate

# Mark valid selectable players.
tag @a[tag=party_kick_candidate] add party_kick_selectable

# Assign a unique ID to each candidate.
# Do NOT reset #party_kick_next here.
execute as @a[tag=party_kick_candidate] store result score @s mr_party_kick_queue run scoreboard players add #party_kick_next mr_party_kick_count 1

# Generate clickable player names.
execute as @a[tag=party_kick_candidate] run function mr_b:ui/lobby/action/party/kick_listing_setup

tellraw @s ["",{"text":""},{"text":"\n"},{"text":"   ---------------------------"}]

# Remove temporary menu tags.
tag @a remove party_kick_candidate
tag @s remove party_kick_menu
