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
# Description: This file places the waiting ores at a block and the six around it.
# Author:      n33d4n4m3
# ...

$execute unless data storage ncm:tabularasa c."$(cx) $(cz)" in minecraft:overworld run data modify storage ncm:tabularasa c."$(cx) $(cz)" set from block $(cx) -64 $(cz) components."minecraft:custom_data"
data remove storage ncm:tr_tmp q.o
$data modify storage ncm:tr_tmp q.o set from storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)"[{x:$(x),y:$(y),z:$(z)}].o
$execute if data storage ncm:tr_tmp q.o run data remove storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)"[{x:$(x),y:$(y),z:$(z)}]
$execute if data storage ncm:tr_tmp q.o unless data storage ncm:tabularasa l[{cx:$(cx),cz:$(cz)}] run data modify storage ncm:tabularasa l append value {cx:$(cx),cz:$(cz)}
execute if data storage ncm:tr_tmp q.o run function ncm:checks/net/util/tr_place with storage ncm:tr_tmp q

# Next block
scoreboard players add #n ncmTR 1
execute if score #n ncmTR matches 7.. run return 0
execute if score #n ncmTR matches 1 run scoreboard players add #qx ncmTR 1
execute if score #n ncmTR matches 2 run scoreboard players remove #qx ncmTR 2
execute if score #n ncmTR matches 3 run scoreboard players add #qx ncmTR 1
execute if score #n ncmTR matches 3 run scoreboard players add #qy ncmTR 1
execute if score #n ncmTR matches 4 run scoreboard players remove #qy ncmTR 2
execute if score #n ncmTR matches 5 run scoreboard players add #qy ncmTR 1
execute if score #n ncmTR matches 5 run scoreboard players add #qz ncmTR 1
execute if score #n ncmTR matches 6 run scoreboard players remove #qz ncmTR 2
execute store result storage ncm:tr_tmp q.x int 1 run scoreboard players get #qx ncmTR
scoreboard players operation #a ncmTR = #qx ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp q.cx int 16 run scoreboard players get #a ncmTR
execute store result storage ncm:tr_tmp q.y int 1 run scoreboard players get #qy ncmTR
scoreboard players operation #a ncmTR = #qy ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp q.l int 1 run scoreboard players get #a ncmTR
execute store result storage ncm:tr_tmp q.z int 1 run scoreboard players get #qz ncmTR
scoreboard players operation #a ncmTR = #qz ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp q.cz int 16 run scoreboard players get #a ncmTR
function ncm:checks/net/util/tr_find with storage ncm:tr_tmp q
