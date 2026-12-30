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
# Description: This file rolls back a section.
# Author:      n33d4n4m3
# ...

data modify storage ncm:tr_tmp s.cx set from storage ncm:tr_tmp w.x
data modify storage ncm:tr_tmp s.cz set from storage ncm:tr_tmp w.z
execute store result storage ncm:tr_tmp s.l int 1 run scoreboard players get #y ncmTR
scoreboard players operation #X ncmTR = #x1 ncmTR
scoreboard players operation #Y ncmTR = #y ncmTR
scoreboard players operation #y1 ncmTR = #y ncmTR
scoreboard players operation #Z ncmTR = #z1 ncmTR
function ncm:checks/net/util/tr_roll with storage ncm:tr_tmp s
function ncm:checks/net/util/tr_waiting with storage ncm:tr_tmp s
execute if data storage ncm:tabularasa l[0] run function ncm:checks/net/util/tr_save with storage ncm:tabularasa l[0]

# Next section
scoreboard players add #y ncmTR 1
execute unless score #y ncmTR matches 20.. run return 0

# Mark the chunk as rolled back
setblock ~ ~ ~ minecraft:bedrock strict
data remove storage ncm:tabularasa c
scoreboard players set #job ncmTR 0
scoreboard players add #done ncmTR 1

# Deleted chunks around that are missing in the list
execute store result score #wx ncmTR run data get storage ncm:tr_tmp w.x
execute store result score #wz ncmTR run data get storage ncm:tr_tmp w.z
execute positioned ~-16 ~ ~-16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:-16,z:-16}
execute positioned ~ ~ ~-16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:0,z:-16}
execute positioned ~16 ~ ~-16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:16,z:-16}
execute positioned ~-16 ~ ~ if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:-16,z:0}
execute positioned ~16 ~ ~ if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:16,z:0}
execute positioned ~-16 ~ ~16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:-16,z:16}
execute positioned ~ ~ ~16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:0,z:16}
execute positioned ~16 ~ ~16 if block ~ ~ ~ minecraft:command_block run function ncm:checks/net/util/tr_queue {x:16,z:16}
