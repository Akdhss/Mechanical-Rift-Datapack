data remove storage mr_b:main gamestate.pregame_prep
data modify storage mr_b:main gamestate.run_ongoing set value 1b
data remove storage mr_b:main gamestate.wave_starting

### initial effects ###
execute as @a if items entity @a armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/gold_plating/gold_plating"}]] run effect give @s absorption infinite 9 true

execute as @e[name=player_spawn,limit=1] run scoreboard players set #mr_spawn mr_wave_enemy 60

execute store result bossbar wave_progress max run scoreboard players get #mr_spawn mr_wave_enemy

# Endless mode (lobby toggle) removes the wave-5 cap; otherwise the run ends after wave 5 + boss.
scoreboard players set #mr_spawn mr_wave_cap 5
execute if score #mr_spawn mr_endless_mode matches 1 run scoreboard players set #mr_spawn mr_wave_cap 2147483647
execute as @e[name=player_spawn,limit=1] run scoreboard players set #mr_spawn mr_wave 1
tag @a remove traitor
execute as @e[name=player_spawn,limit=1] run function mr_b:enemy_wave/wave_scale

execute as @e[name=player_spawn] if score #mr_spawn mr_player_count matches 2.. if score #mr_spawn mr_wave_dlc matches 2 run team modify rift_party friendlyFire true
execute as @e[name=player_spawn] store result score @s mr_dlc_traitor_chance run random value 1..3
execute as @e[name=player_spawn] if score #mr_spawn mr_player_count matches 2.. if score #mr_spawn mr_wave_dlc matches 2 if score @s mr_dlc_traitor_chance matches 1 run tag @r[team=rift_party] add traitor
execute as @a[tag=traitor] run tellraw @s {text:"----- You are the traitor -----",bold:true,color:"dark_red"}


bossbar set wave_delay players @a[tag=test]
execute store result bossbar wave_delay max run scoreboard players get #mr_spawn mr_wave_delay

execute as @e[name=player_spawn] if score #mr_spawn mr_wave_delay matches ..0 run scoreboard players operation #mr_spawn mr_enemy_spawn = #mr_spawn mr_wave_enemy

execute as @a run function mr_b:enemy_wave/credit_clear