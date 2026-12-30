execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..1887 store result score #vy ncmTR run random value 96..99
execute if score #a ncmTR matches 1888..4183 store result score #vy ncmTR run random value 100..103
execute if score #a ncmTR matches 4184..6887 store result score #vy ncmTR run random value 104..107
execute if score #a ncmTR matches 6888..9999 store result score #vy ncmTR run random value 108..111
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
