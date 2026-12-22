# macro: d = difficulty, i = curve index (0-4)
$execute store result score #hp mr_scale_tmp run data get storage mr_b:scale config.hp."$(d)".curve[$(i)]
$execute store result score #hp_step mr_scale_tmp run data get storage mr_b:scale config.hp."$(d)".step
$execute store result score #cnt mr_scale_tmp run data get storage mr_b:scale config.count."$(d)".curve[$(i)]
$execute store result score #cnt_step mr_scale_tmp run data get storage mr_b:scale config.count."$(d)".step
$execute store result score #spd_step mr_scale_tmp run data get storage mr_b:scale config.speed."$(d)".step
execute store result score #spd_cap mr_scale_tmp run data get storage mr_b:scale config.speed.cap
