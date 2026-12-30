execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2389 store result score #vy ncmTR run random value 112..115
execute if score #a ncmTR matches 2390..4852 store result score #vy ncmTR run random value 116..119
execute if score #a ncmTR matches 4853..7389 store result score #vy ncmTR run random value 120..123
execute if score #a ncmTR matches 7390..9999 store result score #vy ncmTR run random value 124..127
function ncm:checks/net/util/tr_table/vein/ore_emerald
