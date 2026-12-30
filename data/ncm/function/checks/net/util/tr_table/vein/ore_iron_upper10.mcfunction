execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2330 store result score #vy ncmTR run random value 160..163
execute if score #a ncmTR matches 2331..4774 store result score #vy ncmTR run random value 164..167
execute if score #a ncmTR matches 4775..7330 store result score #vy ncmTR run random value 168..171
execute if score #a ncmTR matches 7331..9999 store result score #vy ncmTR run random value 172..175
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
