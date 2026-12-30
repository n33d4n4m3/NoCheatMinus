execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2499 store result score #vy ncmTR run random value -64..-61
execute if score #a ncmTR matches 2500..4999 store result score #vy ncmTR run random value -60..-57
execute if score #a ncmTR matches 5000..7499 store result score #vy ncmTR run random value -56..-53
execute if score #a ncmTR matches 7500..9999 store result score #vy ncmTR run random value -52..-49
function ncm:checks/net/util/tr_table/vein/ore_diamond_medium
