execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..3076 store result score #vy ncmTR run random value -16..-13
execute if score #a ncmTR matches 3077..6153 store result score #vy ncmTR run random value -12..-9
execute if score #a ncmTR matches 6154..9230 store result score #vy ncmTR run random value -8..-5
execute if score #a ncmTR matches 9231..9999 store result score #vy ncmTR run random value -4..-1
function ncm:checks/net/util/tr_table/vein/ore_diamond_medium
