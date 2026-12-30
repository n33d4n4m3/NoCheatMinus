execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2375 store result score #vy ncmTR run random value 192..195
execute if score #a ncmTR matches 2376..4834 store result score #vy ncmTR run random value 196..199
execute if score #a ncmTR matches 4835..7375 store result score #vy ncmTR run random value 200..203
execute if score #a ncmTR matches 7376..9999 store result score #vy ncmTR run random value 204..207
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
