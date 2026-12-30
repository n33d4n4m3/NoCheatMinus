execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2703 store result score #vy ncmTR run random value 112..115
execute if score #a ncmTR matches 2704..5271 store result score #vy ncmTR run random value 116..119
execute if score #a ncmTR matches 5272..7703 store result score #vy ncmTR run random value 120..123
execute if score #a ncmTR matches 7704..9999 store result score #vy ncmTR run random value 124..127
function ncm:checks/net/util/tr_table/vein/ore_coal_lower
