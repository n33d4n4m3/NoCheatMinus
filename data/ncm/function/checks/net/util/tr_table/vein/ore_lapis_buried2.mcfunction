execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2499 store result score #vy ncmTR run random value 32..35
execute if score #a ncmTR matches 2500..4999 store result score #vy ncmTR run random value 36..39
execute if score #a ncmTR matches 5000..7499 store result score #vy ncmTR run random value 40..43
execute if score #a ncmTR matches 7500..9999 store result score #vy ncmTR run random value 44..47
function ncm:checks/net/util/tr_table/vein/ore_lapis_buried
