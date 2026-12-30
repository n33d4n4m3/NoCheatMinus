execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2418 store result score #vy ncmTR run random value 160..163
execute if score #a ncmTR matches 2419..4891 store result score #vy ncmTR run random value 164..167
execute if score #a ncmTR matches 4892..7418 store result score #vy ncmTR run random value 168..171
execute if score #a ncmTR matches 7419..9999 store result score #vy ncmTR run random value 172..175
function ncm:checks/net/util/tr_table/vein/ore_emerald
