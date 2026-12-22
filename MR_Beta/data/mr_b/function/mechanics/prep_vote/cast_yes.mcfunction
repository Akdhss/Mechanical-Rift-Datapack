# Only party members can vote, and only during the initial preparation phase.
execute unless entity @s[team=rift_party] run return 0
execute unless data storage mr_b:main gamestate.pregame_prep run return 0

# Prevent duplicate votes.
execute if score @s mr_prep_vote_state matches 1 run return 0

# Record this player's YES vote.
scoreboard players set @s mr_prep_vote_state 1
tellraw @s [{"text":"[ PREP VOTE ] ","color":"gold","bold":true},{"text":"Your vote to start early has been counted.","color":"green"}]
