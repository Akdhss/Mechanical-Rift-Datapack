
# Save the selected ID.
scoreboard players operation #party_kick_target mr_party_kick_id = @s mr_party_kick_target

# Reset and re-enable the selection trigger.
scoreboard players reset @s mr_party_kick_target
scoreboard players enable @s mr_party_kick_target

# Clear any previous target.
tag @a remove party_kick_target

# Find the selected player ONLY among current candidates.
execute as @a[team=rift_party,tag=party_kick_selectable] if score @s mr_party_kick_queue = #party_kick_target mr_party_kick_id run tag @s add party_kick_target

# Check whether a valid target exists.
execute unless entity @a[team=rift_party,tag=party_kick_target] run tellraw @s [{text:"-- That player is no longer in the party or the selection expired. --",color:"red"}]

# Stop if no valid target exists.
execute unless entity @a[team=rift_party,tag=party_kick_target] run tag @a remove party_kick_selectable
execute unless entity @a[team=rift_party,tag=party_kick_target] run return fail

# Check whether the initiator selected themselves.
scoreboard players set @s mr_party_kick_check 0

execute if entity @s[tag=party_kick_target] run scoreboard players set @s mr_party_kick_check 1

execute if score @s mr_party_kick_check matches 1 run tellraw @s [{text:"-- You cannot start a vote to kick yourself. --",color:"red"}]

# Clean up BEFORE returning.
execute if score @s mr_party_kick_check matches 1 run tag @a remove party_kick_target
execute if score @s mr_party_kick_check matches 1 run tag @a remove party_kick_selectable
execute if score @s mr_party_kick_check matches 1 run return fail

# Selection is complete.
tag @a remove party_kick_selectable

# Start voting.
function mr_b:ui/lobby/action/party/kick_start
