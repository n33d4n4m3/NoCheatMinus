execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2777 store result score #vy ncmTR run random value -24..-21
execute if score #a ncmTR matches 2778..9999 store result score #vy ncmTR run random value -20..-17
function ncm:checks/net/util/tr_table/vein/ore_iron_middle
