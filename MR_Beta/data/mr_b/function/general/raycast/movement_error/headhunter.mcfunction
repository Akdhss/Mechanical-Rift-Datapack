# Headhunter: stationary shots remain precise; movement adds a small random angular error.
data merge storage mr_b:raycast_error {yaw:0,pitch:0}
execute unless predicate mr_b:player/movement/neutral store result storage mr_b:raycast_error yaw int 1 run random value -2..2
execute unless predicate mr_b:player/movement/neutral store result storage mr_b:raycast_error pitch int 1 run random value -2..2
function mr_b:general/raycast/movement_error/headhunter_fire with storage mr_b:raycast_error
