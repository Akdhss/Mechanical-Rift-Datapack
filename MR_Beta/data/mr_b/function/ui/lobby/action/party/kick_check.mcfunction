# Pass when YES votes are at least half of the original party size (rounded up).
scoreboard players operation #party_kick_check mr_party_kick_check = #party_kick_yes mr_party_kick_count
scoreboard players operation #party_kick_check mr_party_kick_check *= #party_kick_two mr_party_kick_count
execute if score #party_kick_check mr_party_kick_check >= #party_kick_total mr_party_kick_count run function mr_b:ui/lobby/action/party/kick_pass
