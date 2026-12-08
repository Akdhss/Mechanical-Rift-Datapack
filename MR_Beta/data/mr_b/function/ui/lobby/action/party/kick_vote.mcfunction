# Runs as a voter after clicking YES or NO.
execute if score @s mr_party_kick_voted matches 1 run tellraw @s [{text:"-- You have already voted. --",color:"gray"}]
execute if score @s mr_party_kick_voted matches 1 run scoreboard players reset @s mr_party_kick_vote
execute if score @s mr_party_kick_voted matches 1 run return fail

scoreboard players set @s mr_party_kick_voted 1
execute if score @s mr_party_kick_vote matches 1 run scoreboard players add #party_kick_yes mr_party_kick_count 1
execute if score @s mr_party_kick_vote matches 1 run tellraw @s [{text:"-- You voted YES. --",color:"green"}]
execute if score @s mr_party_kick_vote matches 2 run tellraw @s [{text:"-- You voted NO. --",color:"red"}]
scoreboard players reset @s mr_party_kick_vote
function mr_b:ui/lobby/action/party/kick_check
