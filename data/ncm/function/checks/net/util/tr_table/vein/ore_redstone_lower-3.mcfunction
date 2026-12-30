execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..4078 store result score #vy ncmTR run random value -48..-45
execute if score #a ncmTR matches 4079..7104 store result score #vy ncmTR run random value -44..-41
execute if score #a ncmTR matches 7105..9078 store result score #vy ncmTR run random value -40..-37
execute if score #a ncmTR matches 9079..9999 store result score #vy ncmTR run random value -36..-33
function ncm:checks/net/util/tr_table/vein/ore_redstone_lower
