execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2667 store result score #vy ncmTR run random value 288..291
execute if score #a ncmTR matches 2668..5223 store result score #vy ncmTR run random value 292..295
execute if score #a ncmTR matches 5224..7667 store result score #vy ncmTR run random value 296..299
execute if score #a ncmTR matches 7668..9999 store result score #vy ncmTR run random value 300..303
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
