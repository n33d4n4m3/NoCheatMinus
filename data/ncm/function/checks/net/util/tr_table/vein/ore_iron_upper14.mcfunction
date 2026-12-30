execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2457 store result score #vy ncmTR run random value 224..227
execute if score #a ncmTR matches 2458..4982 store result score #vy ncmTR run random value 228..231
execute if score #a ncmTR matches 4983..7524 store result score #vy ncmTR run random value 232..235
execute if score #a ncmTR matches 7525..9999 store result score #vy ncmTR run random value 236..239
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
