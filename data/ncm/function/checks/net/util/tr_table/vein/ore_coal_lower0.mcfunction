execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..734 store result score #vy ncmTR run random value 0..3
execute if score #a ncmTR matches 735..2646 store result score #vy ncmTR run random value 4..7
execute if score #a ncmTR matches 2647..5734 store result score #vy ncmTR run random value 8..11
execute if score #a ncmTR matches 5735..9999 store result score #vy ncmTR run random value 12..15
function ncm:checks/net/util/tr_table/vein/ore_coal_lower
