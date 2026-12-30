execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2860 store result score #vy ncmTR run random value 144..147
execute if score #a ncmTR matches 2861..5480 store result score #vy ncmTR run random value 148..151
execute if score #a ncmTR matches 5481..7860 store result score #vy ncmTR run random value 152..155
execute if score #a ncmTR matches 7861..9999 store result score #vy ncmTR run random value 156..159
function ncm:checks/net/util/tr_table/vein/ore_coal_lower
