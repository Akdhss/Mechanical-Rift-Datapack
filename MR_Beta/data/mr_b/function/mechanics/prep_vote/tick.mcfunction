# warn-off-file execute-group
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type
# Reset vote counters.
scoreboard players set #prep_vote_yes mr_prep_vote_count 0
scoreboard players set #prep_vote_total mr_prep_vote_count 0
execute as @a[team=rift_party] run scoreboard players operation @s mr_prep_vote_state = @s mr_prep_start_vote

# Count YES votes from the actual party.
execute as @a[team=rift_party,scores={mr_prep_vote_state=1}] run scoreboard players add #prep_vote_yes mr_prep_vote_count 1

# Count all current party members.
execute as @a[team=rift_party] run scoreboard players add #prep_vote_total mr_prep_vote_count 1

# Required votes: half the party, rounded up.
scoreboard players operation #prep_vote_needed mr_prep_vote_count = #prep_vote_total mr_prep_vote_count
scoreboard players add #prep_vote_needed mr_prep_vote_count 1
scoreboard players operation #prep_vote_needed mr_prep_vote_count /= #prep_vote_two mr_prep_vote_count

# Start the first wave immediately when the threshold is reached.
execute if score #prep_vote_total mr_prep_vote_count matches 1.. if score #prep_vote_yes mr_prep_vote_count >= #prep_vote_needed mr_prep_vote_count run tellraw @a[team=rift_party] [{"text":"[ PREP VOTE PASSED ] ","color":"green","bold":true},{"text":"The party voted to begin the first wave early.","color":"gray"}]
execute if score #prep_vote_total mr_prep_vote_count matches 1.. if score #prep_vote_yes mr_prep_vote_count >= #prep_vote_needed mr_prep_vote_count run scoreboard players set @e[name=player_spawn] mr_wave_delay 1

execute if score #prep_vote_total mr_prep_vote_count matches 1.. if score #prep_vote_yes mr_prep_vote_count >= #prep_vote_needed mr_prep_vote_count as @a[team=rift_party] run scoreboard players set @s mr_prep_vote_state 0
execute if score #prep_vote_total mr_prep_vote_count matches 1.. if score #prep_vote_yes mr_prep_vote_count >= #prep_vote_needed mr_prep_vote_count as @a[team=rift_party] run scoreboard players set @s mr_prep_start_vote 0
