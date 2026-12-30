execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2234 store result score #vy ncmTR run random value 128..131
execute if score #a ncmTR matches 2235..4646 store result score #vy ncmTR run random value 132..135
execute if score #a ncmTR matches 4647..7234 store result score #vy ncmTR run random value 136..139
execute if score #a ncmTR matches 7235..9999 store result score #vy ncmTR run random value 140..143
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
