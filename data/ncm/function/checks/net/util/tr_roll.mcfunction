#   This program is free software: you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation, either version 3 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program.  If not, see <http://www.gnu.org/licenses/>.
#
#
# ...
# Description: This file rolls new ores for a section.
# Author:      n33d4n4m3
# ...

$execute unless data storage ncm:tabularasa c."$(cx) $(cz)" in minecraft:overworld run data modify storage ncm:tabularasa c."$(cx) $(cz)" set from block $(cx) -64 $(cz) components."minecraft:custom_data"
scoreboard players set #new ncmTR 0
$execute if score #Y ncmTR matches -4..20 if data storage ncm:tabularasa c."$(cx) $(cz)" unless data storage ncm:tabularasa c."$(cx) $(cz)".r."$(l)" run scoreboard players set #new ncmTR 1
$execute if score #new ncmTR matches 1 run data modify storage ncm:tabularasa c."$(cx) $(cz)".r."$(l)" set value 1b
$execute if score #new ncmTR matches 1 unless data storage ncm:tabularasa l[{cx:$(cx),cz:$(cz)}] run data modify storage ncm:tabularasa l append value {cx:$(cx),cz:$(cz)}
scoreboard players operation #rolled ncmTR += #new ncmTR
$scoreboard players set #bx ncmTR $(cx)
$scoreboard players set #bz ncmTR $(cz)
$execute if score #new ncmTR matches 1 run function ncm:checks/net/util/tr_table/section/y$(l)

# Next section
scoreboard players add #Z ncmTR 1
execute if score #Z ncmTR > #z1 ncmTR run scoreboard players add #Y ncmTR 1
execute if score #Z ncmTR > #z1 ncmTR run scoreboard players operation #Z ncmTR = #z0 ncmTR
execute if score #Y ncmTR > #y1 ncmTR run scoreboard players add #X ncmTR 1
execute if score #Y ncmTR > #y1 ncmTR run scoreboard players operation #Y ncmTR = #y0 ncmTR
execute if score #X ncmTR > #x1 ncmTR run return 0
execute store result storage ncm:tr_tmp s.cx int 16 run scoreboard players get #X ncmTR
execute store result storage ncm:tr_tmp s.l int 1 run scoreboard players get #Y ncmTR
execute store result storage ncm:tr_tmp s.cz int 16 run scoreboard players get #Z ncmTR
function ncm:checks/net/util/tr_roll with storage ncm:tr_tmp s
