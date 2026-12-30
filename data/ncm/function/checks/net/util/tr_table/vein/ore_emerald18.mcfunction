execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2580 store result score #vy ncmTR run random value 288..291
execute if score #a ncmTR matches 2581..5107 store result score #vy ncmTR run random value 292..295
execute if score #a ncmTR matches 5108..7580 store result score #vy ncmTR run random value 296..299
execute if score #a ncmTR matches 7581..9999 store result score #vy ncmTR run random value 300..303
function ncm:checks/net/util/tr_table/vein/ore_emerald
