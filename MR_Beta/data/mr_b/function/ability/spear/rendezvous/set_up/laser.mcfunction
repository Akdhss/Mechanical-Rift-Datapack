




particle dust{color:[0.95,0.65,0.31],scale:.5} ~ ~ ~ 0.05 0.05 0.05 0 1 force

scoreboard players add .distance global_range 1

execute if score .distance global_range matches ..50 positioned ^ ^ ^.5 if function mr_b:general/raycast/step run function mr_b:ability/spear/rendezvous/set_up/laser

execute if entity @s[tag=!set_up_done] run function mr_b:ability/spear/rendezvous/set_up/collision