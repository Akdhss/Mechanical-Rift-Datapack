# All relic passives are evaluated as the owning player.
# They only function while that player's run relics are applied and the run is active.
execute unless entity @s[tag=mr_relic_applied] run return 0
execute unless entity @e[name=player_spawn,type=marker,tag=run_ongoing,limit=1] run return 0

# Threat Awareness: private glow particles visible only to this player.
execute if score @s mr_relic_threat matches 1.. run scoreboard players add @s mr_relic_threat_timer 1
execute if score @s mr_relic_threat matches 1.. if score @s mr_relic_threat_timer matches 10.. run function mr_b:mechanics/relic/passive/threat_awareness
execute if score @s mr_relic_threat_timer matches 10.. run scoreboard players set @s mr_relic_threat_timer 0

# Unstoppable: cleanse the first immobilizing effect when off cooldown.
execute if score @s mr_relic_unstoppable_cd matches 1.. run scoreboard players remove @s mr_relic_unstoppable_cd 1
execute if score @s mr_relic_unstoppable matches 1.. unless entity @s[tag=mr_relic_unstoppable_seen] if score @s mr_relic_unstoppable_cd matches ..0 if entity @s[tag=mr_bind] run function mr_b:mechanics/relic/passive/unstoppable_bind
execute if score @s mr_relic_unstoppable matches 1.. unless entity @s[tag=mr_relic_unstoppable_seen] if score @s mr_relic_unstoppable_cd matches ..0 if entity @s[tag=mr_freeze] run function mr_b:mechanics/relic/passive/unstoppable_freeze
execute if score @s mr_relic_unstoppable matches 1.. unless entity @s[tag=mr_relic_unstoppable_seen] if score @s mr_relic_unstoppable_cd matches ..0 if entity @s[tag=mr_stun] run function mr_b:mechanics/relic/passive/unstoppable_stun
execute if entity @s[tag=mr_bind] run tag @s add mr_relic_unstoppable_seen
execute if entity @s[tag=mr_freeze] run tag @s add mr_relic_unstoppable_seen
execute if entity @s[tag=mr_stun] run tag @s add mr_relic_unstoppable_seen
execute unless entity @s[tag=mr_bind] unless entity @s[tag=mr_freeze] unless entity @s[tag=mr_stun] run tag @s remove mr_relic_unstoppable_seen

# Quick Cycle: add 10/15/20% extra progress to the player's active ability cooldowns.
execute if score @s mr_relic_quickcycle matches 1 run scoreboard players add @s mr_relic_quickcycle_progress 10
execute if score @s mr_relic_quickcycle matches 2 run scoreboard players add @s mr_relic_quickcycle_progress 15
execute if score @s mr_relic_quickcycle matches 3 run scoreboard players add @s mr_relic_quickcycle_progress 20
execute if score @s mr_relic_quickcycle_progress matches 100.. run function mr_b:mechanics/relic/passive/quick_cycle
