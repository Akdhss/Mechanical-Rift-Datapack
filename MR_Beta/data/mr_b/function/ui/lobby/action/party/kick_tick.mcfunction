# Global vote timer and disconnect handling.
execute unless score #party_kick_active mr_party_kick_count matches 1 run return 0
execute unless entity @a[team=rift_party,tag=party_kick_target] run function mr_b:ui/lobby/action/party/kick_fail
execute unless score #party_kick_active mr_party_kick_count matches 1 run return 0
scoreboard players remove #party_kick_timer mr_party_kick_timer 1
execute if score #party_kick_timer mr_party_kick_timer matches ..0 run function mr_b:ui/lobby/action/party/kick_fail
