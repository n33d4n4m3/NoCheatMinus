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
# Description: This file deletes buried ores and rolls new ones when somebody digs (AntiXray).
# Author:      n33d4n4m3
# ...

scoreboard players add #clock ncmTR 1
scoreboard players set #rolled ncmTR 0
scoreboard players operation #c40 ncmTR = #clock ncmTR
scoreboard players operation #c40 ncmTR %= #40 ncmTR
scoreboard players operation #c10 ncmTR = #clock ncmTR
scoreboard players operation #c10 ncmTR %= #10 ncmTR
tag @a remove ncmTRHere
execute as @a at @s if dimension minecraft:overworld run tag @s add ncmTRHere

execute if score #c40 ncmTR matches 0 run data remove storage ncm:tabularasa c

# Digging
execute if score DataHolder ncmcm_NETTR matches 1 as @a[tag=ncmTRHere,gamemode=!spectator] at @s anchored eyes positioned ^ ^ ^0.5 run function ncm:checks/net/util/tr_ray

# Roll back
execute if score DataHolder ncmcm_NETTR matches 2 run stopwatch restart ncm:tabularasa
execute if score DataHolder ncmcm_NETTR matches 2 run return run function ncm:checks/net/util/tr_back with storage ncm:tr_tmp w

# Search chunks.
execute if score DataHolder ncmc_tr_1 matches ..0 run return 0
execute as @a[tag=ncmTRHere] run function ncm:checks/net/util/tr_track
tag @a[tag=!ncmTRHere] remove ncmTRTodo
stopwatch restart ncm:tabularasa
scoreboard players set #tries ncmTR 0
function ncm:checks/net/util/tr_loop with storage ncm:tr_tmp w
