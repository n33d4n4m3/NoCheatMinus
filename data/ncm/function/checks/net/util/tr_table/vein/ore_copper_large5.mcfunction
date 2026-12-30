execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..3087 store result score #vy ncmTR run random value 80..83
execute if score #a ncmTR matches 3088..5783 store result score #vy ncmTR run random value 84..87
execute if score #a ncmTR matches 5784..8087 store result score #vy ncmTR run random value 88..91
execute if score #a ncmTR matches 8088..9999 store result score #vy ncmTR run random value 92..95
function ncm:checks/net/util/tr_table/vein/ore_copper_large
