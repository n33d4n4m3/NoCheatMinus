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
# Description: This file walks along a ring of chunks and stops at the first one with something to do.
# Author:      n33d4n4m3
# ...

# Bedrock: not deleted yet. /place needs the chunks around.
execute if block ~ ~ ~ minecraft:bedrock if loaded ~-16 ~ ~-16 if loaded ~-16 ~ ~ if loaded ~-16 ~ ~16 if loaded ~ ~ ~-16 if loaded ~ ~ ~ if loaded ~ ~ ~16 if loaded ~16 ~ ~-16 if loaded ~16 ~ ~ if loaded ~16 ~ ~16 run scoreboard players set #job ncmTR 3
execute if score #job ncmTR matches 3 run return run summon minecraft:marker ~ ~ ~ {Tags:["ncmTRChunk"]}

execute if score #left ncmTR matches ..0 run return run scoreboard players set #job ncmTR 0

# Next chunk, turn at the corners.
scoreboard players remove #left ncmTR 1
scoreboard players operation #a ncmTR = #left ncmTR
scoreboard players operation #a ncmTR %= #side ncmTR
execute if score #a ncmTR matches 0 positioned ^ ^ ^16 rotated ~-90 ~ run return run function ncm:checks/net/util/tr_ring
execute positioned ^ ^ ^16 run function ncm:checks/net/util/tr_ring
