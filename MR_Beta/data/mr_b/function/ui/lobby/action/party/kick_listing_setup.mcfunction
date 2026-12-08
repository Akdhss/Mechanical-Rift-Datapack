# Store THIS player's individual ID.
execute store result storage mr_b:party_kick id.queue int 1 run scoreboard players get @s mr_party_kick_queue

# Immediately generate THIS player's clickable message.
function mr_b:ui/lobby/action/party/kick_listing with storage mr_b:party_kick id