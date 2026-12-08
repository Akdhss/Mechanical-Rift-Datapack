# Every 20 seconds: half the time swap two players, half the time swap a player and enemy.

execute store result score #mr_boogie_roll global_random run random value 1..100
execute if score #mr_boogie_roll global_random matches 1..50 if entity @a[team=rift_party,tag=party_alive,limit=2] run function mr_b:mechanics/modifiers/boogie/swap_players
execute if score #mr_boogie_roll global_random matches 51..100 run function mr_b:mechanics/modifiers/boogie/swap_enemy_player
