# projectile_spawned entry point. All logic lives in mr_b:bow/shot/_ (data from mr_b:bow defs).
data modify storage mr_b:bow shot set from storage mr_b:bow defs.debilitation
function mr_b:bow/shot/_ with storage mr_b:bow shot
