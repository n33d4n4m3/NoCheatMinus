execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..4078 store result score #vy ncmTR run random value 16..19
execute if score #a ncmTR matches 4079..7104 store result score #vy ncmTR run random value 20..23
execute if score #a ncmTR matches 7105..9078 store result score #vy ncmTR run random value 24..27
execute if score #a ncmTR matches 9079..9999 store result score #vy ncmTR run random value 28..31
function ncm:checks/net/util/tr_table/vein/ore_lapis
