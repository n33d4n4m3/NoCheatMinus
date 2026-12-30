execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..4443 store result score #vy ncmTR run random value 64..67
execute if score #a ncmTR matches 4444..8887 store result score #vy ncmTR run random value 68..71
execute if score #a ncmTR matches 8888..9998 store result score #vy ncmTR run random value 72..75
execute if score #a ncmTR matches 9999..9999 store result score #vy ncmTR run random value 76..79
function ncm:checks/net/util/tr_table/vein/ore_iron_small
