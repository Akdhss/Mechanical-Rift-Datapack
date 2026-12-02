# bow_type 1 = Sonic Boom, 2 = Debilitation, 3 = Aetherline.
# Charge only builds while that enchant's cooldown is finished (same rule as before).
execute if score @s mr_bow_type matches 1 unless score @s mr_enchant_sonic_time matches 1.. run scoreboard players add @s mr_player_bow_charge 1
execute if score @s mr_bow_type matches 2 unless score @s mr_enchant_debil_time matches 1.. run scoreboard players add @s mr_player_bow_charge 1
execute if score @s mr_bow_type matches 3 unless score @s mr_enchant_aether_time matches 1.. run scoreboard players add @s mr_player_bow_charge 1

execute if score @s mr_player_bow_charge matches 20 at @s run function mr_b:bow/charge/full
execute if score @s mr_player_bow_charge matches 20.. at @s run particle trial_spawner_detection_ominous ~ ~.5 ~ .3 .4 .3 0 3
execute if score @s mr_player_bow_charge matches 20.. at @s run particle trial_spawner_detection ~ ~.5 ~ .3 .4 .3 0 3
