execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2355 store result score #vy ncmTR run random value 176..179
execute if score #a ncmTR matches 2356..4807 store result score #vy ncmTR run random value 180..183
execute if score #a ncmTR matches 4808..7355 store result score #vy ncmTR run random value 184..187
execute if score #a ncmTR matches 7356..9999 store result score #vy ncmTR run random value 188..191
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
