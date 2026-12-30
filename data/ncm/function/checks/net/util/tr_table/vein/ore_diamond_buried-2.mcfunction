execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2860 store result score #vy ncmTR run random value -32..-29
execute if score #a ncmTR matches 2861..5480 store result score #vy ncmTR run random value -28..-25
execute if score #a ncmTR matches 5481..7860 store result score #vy ncmTR run random value -24..-21
execute if score #a ncmTR matches 7861..9999 store result score #vy ncmTR run random value -20..-17
function ncm:checks/net/util/tr_table/vein/ore_diamond_buried
