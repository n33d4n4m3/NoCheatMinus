execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2037 store result score #vy ncmTR run random value 0..3
execute if score #a ncmTR matches 2038..4383 store result score #vy ncmTR run random value 4..7
execute if score #a ncmTR matches 4384..7037 store result score #vy ncmTR run random value 8..11
execute if score #a ncmTR matches 7038..9999 store result score #vy ncmTR run random value 12..15
function ncm:checks/net/util/tr_table/vein/ore_iron_middle
