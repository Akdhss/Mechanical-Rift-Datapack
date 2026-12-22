# Ends an endless run as a cleared run (floor_clear pays out as usual). Run while the party is alive.
scoreboard players set #mr_spawn mr_wave_cap 5
scoreboard players set #mr_spawn mr_wave 6
kill @e[tag=wave_mob]
