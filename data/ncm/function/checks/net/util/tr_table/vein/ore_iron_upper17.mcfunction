execute store result score #a ncmTR run random value 0..9999
execute if score #a ncmTR matches 0..2641 store result score #vy ncmTR run random value 272..275
execute if score #a ncmTR matches 2642..5188 store result score #vy ncmTR run random value 276..279
execute if score #a ncmTR matches 5189..7641 store result score #vy ncmTR run random value 280..283
execute if score #a ncmTR matches 7642..9999 store result score #vy ncmTR run random value 284..287
function ncm:checks/net/util/tr_table/vein/ore_iron_upper
