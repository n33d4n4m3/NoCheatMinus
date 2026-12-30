execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..3356 store result score #vy ncmTR run random value 32..35
execute if score #a ncmTR matches 3357..6142 store result score #vy ncmTR run random value 36..39
execute if score #a ncmTR matches 6143..8356 store result score #vy ncmTR run random value 40..43
execute if score #a ncmTR matches 8357..9999 store result score #vy ncmTR run random value 44..47
function ncm:checks/net/util/tr_table/vein/ore_iron_middle
