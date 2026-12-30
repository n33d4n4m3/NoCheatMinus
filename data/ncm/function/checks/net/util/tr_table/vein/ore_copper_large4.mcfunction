execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2860 store result score #vy ncmTR run random value 64..67
execute if score #a ncmTR matches 2861..5480 store result score #vy ncmTR run random value 68..71
execute if score #a ncmTR matches 5481..7860 store result score #vy ncmTR run random value 72..75
execute if score #a ncmTR matches 7861..9999 store result score #vy ncmTR run random value 76..79
function ncm:checks/net/util/tr_table/vein/ore_copper_large
