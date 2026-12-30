execute store result score #vx ncmTR run random value 0..15
scoreboard players operation #vx ncmTR += #bx ncmTR
execute store result score #vz ncmTR run random value 0..15
scoreboard players operation #vz ncmTR += #bz ncmTR
execute store result storage ncm:tr_tmp v.x int 1 run scoreboard players get #vx ncmTR
execute store result storage ncm:tr_tmp v.y int 1 run scoreboard players get #vy ncmTR
execute store result storage ncm:tr_tmp v.z int 1 run scoreboard players get #vz ncmTR
execute store result storage ncm:tr_tmp v.i int 1 run random value 0..47
data modify storage ncm:tr_tmp e.o set value "redstone"
function ncm:checks/net/util/tr_table/vein/ore_redstone_lower_go with storage ncm:tr_tmp v
