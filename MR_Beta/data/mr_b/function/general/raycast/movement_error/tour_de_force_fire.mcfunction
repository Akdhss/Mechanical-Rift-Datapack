# Macro: apply the shot's angular error, then run the existing TDF raycast.
$execute rotated ~$(yaw) ~$(pitch) positioned ^ ^ ^ run function mr_b:ability/crossbow/tour_de_force/raycast/laser
