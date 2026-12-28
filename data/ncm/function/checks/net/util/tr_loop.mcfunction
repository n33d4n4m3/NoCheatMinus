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
# Description: This file works on chunks until the time is up.
# Author:      n33d4n4m3
# ...

# Current chunk
$execute if score #job ncmTR matches 1 in minecraft:overworld positioned $(x) $(y) $(z) run function ncm:checks/net/util/tr_work

# Next ring of chunks around a player.
$execute if score #job ncmTR matches 2 in minecraft:overworld positioned $(x) $(y) $(z) rotated 0 0 run function ncm:checks/net/util/tr_ring

# Nothing found, one ring further.
execute if score #job ncmTR matches 0 as @a[tag=ncmTRNext] run scoreboard players add @s ncmTRRing 1
execute if score #job ncmTR matches 0 as @a[tag=ncmTRNext] if score @s ncmTRRing > DataHolder ncmc_tr_2 run tag @s remove ncmTRTodo
tag @a[tag=ncmTRNext] remove ncmTRNext

# Found a chunk.
execute if score #job ncmTR matches 3 store result score #x ncmTR run data get entity @e[type=minecraft:marker,tag=ncmTRChunk,limit=1] Pos[0] 0.0625
execute if score #job ncmTR matches 3 store result score #z ncmTR run data get entity @e[type=minecraft:marker,tag=ncmTRChunk,limit=1] Pos[2] 0.0625
execute if score #job ncmTR matches 3 run scoreboard players set #y ncmTR -4
execute if score #job ncmTR matches 3 run kill @e[type=minecraft:marker,tag=ncmTRChunk]
execute if score #job ncmTR matches 3 run scoreboard players set #job ncmTR 1
execute if score #job ncmTR matches 1 store result storage ncm:tr_tmp w.x int 16 run scoreboard players get #x ncmTR
execute if score #job ncmTR matches 1 store result storage ncm:tr_tmp w.y int 16 run scoreboard players get #y ncmTR
execute if score #job ncmTR matches 1 store result storage ncm:tr_tmp w.z int 16 run scoreboard players get #z ncmTR

execute store result score #ms ncmTR run stopwatch query ncm:tabularasa 1000
execute if score #ms ncmTR >= DataHolder ncmc_tr_1 run return 0

execute if score #job ncmTR matches 1 run return run function ncm:checks/net/util/tr_loop with storage ncm:tr_tmp w

# Choose a player.
scoreboard players add #tries ncmTR 1
execute if score #tries ncmTR matches 6.. run return 0
tag @a[tag=ncmTRTodo,sort=random,limit=1] add ncmTRNext
execute unless entity @a[tag=ncmTRNext] run return 0

# The ring starts in a corner.
execute store result score #left ncmTR run scoreboard players get @a[tag=ncmTRNext,limit=1] ncmTRRing
scoreboard players operation #x ncmTR = @a[tag=ncmTRNext,limit=1] ncmTRChunkX
scoreboard players operation #x ncmTR -= #left ncmTR
scoreboard players operation #z ncmTR = @a[tag=ncmTRNext,limit=1] ncmTRChunkZ
scoreboard players operation #z ncmTR -= #left ncmTR
execute store result storage ncm:tr_tmp w.x int 16 run scoreboard players get #x ncmTR
execute store result storage ncm:tr_tmp w.z int 16 run scoreboard players get #z ncmTR
data modify storage ncm:tr_tmp w.y set value -64
scoreboard players operation #side ncmTR = #left ncmTR
scoreboard players operation #side ncmTR += #left ncmTR
scoreboard players operation #left ncmTR *= #8 ncmTR
scoreboard players set #job ncmTR 2
function ncm:checks/net/util/tr_loop with storage ncm:tr_tmp w
