execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2434 store result score #vy ncmTR run random value 208..211
execute if score #a ncmTR matches 2435..4912 store result score #vy ncmTR run random value 212..215
execute if score #a ncmTR matches 4913..7434 store result score #vy ncmTR run random value 216..219
execute if score #a ncmTR matches 7435..9999 store result score #vy ncmTR run random value 220..223
function ncm:checks/net/util/tr_table/vein/ore_emerald
