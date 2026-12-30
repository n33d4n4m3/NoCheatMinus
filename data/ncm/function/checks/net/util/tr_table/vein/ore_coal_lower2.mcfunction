execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2129 store result score #vy ncmTR run random value 32..35
execute if score #a ncmTR matches 2130..4506 store result score #vy ncmTR run random value 36..39
execute if score #a ncmTR matches 4507..7129 store result score #vy ncmTR run random value 40..43
execute if score #a ncmTR matches 7130..9999 store result score #vy ncmTR run random value 44..47
function ncm:checks/net/util/tr_table/vein/ore_coal_lower
