# Ray step. Enemies already hit are tagged mr_ray_hit and skipped (cleaned up in mr_b:bow/shot/fire),
# so collision runs once per enemy instead of once per enemy per step.
execute as @e[team=rift_enemy,tag=!mr_ray_hit,distance=..4.5] run function mr_b:enchant/bow/sonic_boom/sonic_collision

particle sonic_boom ~ ~ ~ 0 0 0 0.0 1 force

scoreboard players add .distance global_range 1

# (removed: a playsound at volume 0.001 every step - its audible range was ~0.02 blocks)
execute if score .distance global_range matches ..300 positioned ^ ^ ^.25 rotated ~ ~ run function mr_b:enchant/bow/sonic_boom/sonic_laser
