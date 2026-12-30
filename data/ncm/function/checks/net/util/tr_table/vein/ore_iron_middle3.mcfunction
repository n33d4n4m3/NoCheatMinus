execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..6666 store result score #vy ncmTR run random value 48..51
execute if score #a ncmTR matches 6667..9777 store result score #vy ncmTR run random value 52..55
execute if score #a ncmTR matches 9778..9999 store result score #vy ncmTR run random value 56..59
function ncm:checks/net/util/tr_table/vein/ore_iron_middle
