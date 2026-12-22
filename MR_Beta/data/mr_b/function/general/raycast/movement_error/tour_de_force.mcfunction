# Tour de Force: stationary shots remain precise; movement adds a small random angular error.
data merge storage mr_b:raycast_error {yaw:0,pitch:0}
execute unless predicate mr_b:player/movement/neutral store result storage mr_b:raycast_error yaw int 1 run random value -4..4
execute unless predicate mr_b:player/movement/neutral store result storage mr_b:raycast_error pitch int 1 run random value -4..4
function mr_b:general/raycast/movement_error/tour_de_force_fire with storage mr_b:raycast_error
