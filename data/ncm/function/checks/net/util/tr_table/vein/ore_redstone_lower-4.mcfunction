execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..3087 store result score #vy ncmTR run random value -64..-61
execute if score #a ncmTR matches 3088..5783 store result score #vy ncmTR run random value -60..-57
execute if score #a ncmTR matches 5784..8087 store result score #vy ncmTR run random value -56..-53
execute if score #a ncmTR matches 8088..9999 store result score #vy ncmTR run random value -52..-49
function ncm:checks/net/util/tr_table/vein/ore_redstone_lower
