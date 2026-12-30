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
# Description: This file starts to roll back all chunks.
# Author:      n33d4n4m3
# ...

# Chunk that was only halfway deleted
$execute if score DataHolder ncmcm_NETTR matches 1 if score #job ncmTR matches 1 in minecraft:overworld if block $(x) -64 $(z) minecraft:bedrock run data modify storage ncm:tabularasa d append value $(x)
$execute if score DataHolder ncmcm_NETTR matches 1 if score #job ncmTR matches 1 in minecraft:overworld if block $(x) -64 $(z) minecraft:bedrock run data modify storage ncm:tabularasa d append value $(z)
$execute if score DataHolder ncmcm_NETTR matches 1 if score #job ncmTR matches 1 in minecraft:overworld if block $(x) -64 $(z) minecraft:bedrock run setblock $(x) -64 $(z) minecraft:command_block{components:{"minecraft:custom_data":{r:{}}}} strict

data remove storage ncm:tabularasa c
scoreboard players add #run ncmTR 1
scoreboard players set #done ncmTR 0
scoreboard players set #job ncmTR 0
scoreboard players set DataHolder ncmcm_NETTR 2
