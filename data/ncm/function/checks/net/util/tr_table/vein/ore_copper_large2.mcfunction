execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2234 store result score #vy ncmTR run random value 32..35
execute if score #a ncmTR matches 2235..4646 store result score #vy ncmTR run random value 36..39
execute if score #a ncmTR matches 4647..7234 store result score #vy ncmTR run random value 40..43
execute if score #a ncmTR matches 7235..9999 store result score #vy ncmTR run random value 44..47
function ncm:checks/net/util/tr_table/vein/ore_copper_large
