execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2760 store result score #vy ncmTR run random value -48..-45
execute if score #a ncmTR matches 2761..5347 store result score #vy ncmTR run random value -44..-41
execute if score #a ncmTR matches 5348..7760 store result score #vy ncmTR run random value -40..-37
execute if score #a ncmTR matches 7761..9999 store result score #vy ncmTR run random value -36..-33
function ncm:checks/net/util/tr_table/vein/ore_diamond_buried
