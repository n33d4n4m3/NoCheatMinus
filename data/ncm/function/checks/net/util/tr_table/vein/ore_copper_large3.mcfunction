execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2760 store result score #vy ncmTR run random value 48..51
execute if score #a ncmTR matches 2761..5347 store result score #vy ncmTR run random value 52..55
execute if score #a ncmTR matches 5348..7760 store result score #vy ncmTR run random value 56..59
execute if score #a ncmTR matches 7761..9999 store result score #vy ncmTR run random value 60..63
function ncm:checks/net/util/tr_table/vein/ore_copper_large
