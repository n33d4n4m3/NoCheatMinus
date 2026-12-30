execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..4999 store result score #vy ncmTR run random value 136..139
execute if score #a ncmTR matches 5000..9999 store result score #vy ncmTR run random value 140..143
function ncm:checks/net/util/tr_table/vein/ore_coal_upper
