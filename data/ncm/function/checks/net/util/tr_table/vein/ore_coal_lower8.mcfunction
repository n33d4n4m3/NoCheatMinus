execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2760 store result score #vy ncmTR run random value 128..131
execute if score #a ncmTR matches 2761..5347 store result score #vy ncmTR run random value 132..135
execute if score #a ncmTR matches 5348..7760 store result score #vy ncmTR run random value 136..139
execute if score #a ncmTR matches 7761..9999 store result score #vy ncmTR run random value 140..143
function ncm:checks/net/util/tr_table/vein/ore_coal_lower
