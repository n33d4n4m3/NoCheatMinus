execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2424 store result score #vy ncmTR run random value 176..179
execute if score #a ncmTR matches 2425..4899 store result score #vy ncmTR run random value 180..183
execute if score #a ncmTR matches 4900..7424 store result score #vy ncmTR run random value 184..187
execute if score #a ncmTR matches 7425..9999 store result score #vy ncmTR run random value 188..191
function ncm:checks/net/util/tr_table/vein/ore_emerald
