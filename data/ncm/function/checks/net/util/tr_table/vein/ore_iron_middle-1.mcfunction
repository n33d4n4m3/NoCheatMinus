execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..1590 store result score #vy ncmTR run random value -16..-13
execute if score #a ncmTR matches 1591..3787 store result score #vy ncmTR run random value -12..-9
execute if score #a ncmTR matches 3788..6590 store result score #vy ncmTR run random value -8..-5
execute if score #a ncmTR matches 6591..9999 store result score #vy ncmTR run random value -4..-1
function ncm:checks/net/util/tr_table/vein/ore_iron_middle
