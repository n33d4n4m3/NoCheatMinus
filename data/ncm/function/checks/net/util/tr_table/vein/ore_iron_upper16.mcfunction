execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2622 store result score #vy ncmTR run random value 256..259
execute if score #a ncmTR matches 2623..5163 store result score #vy ncmTR run random value 260..263
execute if score #a ncmTR matches 5164..7622 store result score #vy ncmTR run random value 264..267
execute if score #a ncmTR matches 7623..9999 store result score #vy ncmTR run random value 268..271
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
