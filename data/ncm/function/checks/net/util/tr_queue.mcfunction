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
# Description: This file adds a chunk to the list of deleted chunks.
# Author:      n33d4n4m3
# ...

execute store result score #a ncmTR run data get block ~ ~ ~ components."minecraft:custom_data".q
execute if score #a ncmTR = #run ncmTR run return 0
execute store result block ~ ~ ~ components."minecraft:custom_data".q int 1 run scoreboard players get #run ncmTR

$scoreboard players set #a ncmTR $(x)
execute store result storage ncm:tr_tmp n.x int 1 run scoreboard players operation #a ncmTR += #wx ncmTR
$scoreboard players set #a ncmTR $(z)
execute store result storage ncm:tr_tmp n.z int 1 run scoreboard players operation #a ncmTR += #wz ncmTR
data modify storage ncm:tabularasa d append from storage ncm:tr_tmp n.x
data modify storage ncm:tabularasa d append from storage ncm:tr_tmp n.z
