execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2473 store result score #vy ncmTR run random value 224..227
execute if score #a ncmTR matches 2474..4988 store result score #vy ncmTR run random value 228..231
execute if score #a ncmTR matches 4989..7514 store result score #vy ncmTR run random value 232..235
execute if score #a ncmTR matches 7515..9999 store result score #vy ncmTR run random value 236..239
function ncm:checks/net/util/tr_table/vein/ore_emerald
