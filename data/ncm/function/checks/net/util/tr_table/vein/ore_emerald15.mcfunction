execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2563 store result score #vy ncmTR run random value 240..243
execute if score #a ncmTR matches 2564..5084 store result score #vy ncmTR run random value 244..247
execute if score #a ncmTR matches 5085..7563 store result score #vy ncmTR run random value 248..251
execute if score #a ncmTR matches 7564..9999 store result score #vy ncmTR run random value 252..255
function ncm:checks/net/util/tr_table/vein/ore_emerald
