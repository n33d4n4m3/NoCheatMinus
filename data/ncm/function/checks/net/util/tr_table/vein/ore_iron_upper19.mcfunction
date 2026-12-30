execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2703 store result score #vy ncmTR run random value 304..307
execute if score #a ncmTR matches 2704..5271 store result score #vy ncmTR run random value 308..311
execute if score #a ncmTR matches 5272..7703 store result score #vy ncmTR run random value 312..315
execute if score #a ncmTR matches 7704..9999 store result score #vy ncmTR run random value 316..319
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
