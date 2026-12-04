# FOV in vanilla scales with movement speed, so lowering it is the zoom.
attribute @s movement_speed modifier remove tdf_zoom
attribute @s jump_strength modifier remove tdf_zoom
execute if score @s mr_tdf_scope matches 1 run attribute @s movement_speed modifier add tdf_zoom -0.75 add_multiplied_total
execute if score @s mr_tdf_scope matches 2 run attribute @s movement_speed modifier add tdf_zoom -1 add_multiplied_total
execute if score @s mr_tdf_scope matches 2 run attribute @s jump_strength modifier add tdf_zoom -1 add_multiplied_total
execute if score @s mr_tdf_scope matches 1.. run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.6 1.6
execute if score @s mr_tdf_scope matches 0 run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.6 1.2
