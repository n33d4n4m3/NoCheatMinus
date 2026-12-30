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
# Description: This file shows the ores around the block a player looks at.
# Author:      n33d4n4m3
# ...

scoreboard players add #step ncmTR 1
execute if score #step ncmTR matches ..10 if block ~ ~ ~ #ncm:tr_clear positioned ^ ^ ^0.5 run return run function ncm:checks/net/util/tr_ray
scoreboard players set #step ncmTR 0
execute if block ~ ~ ~ #ncm:tr_clear run return 0

execute if score #rolled ncmTR matches 8.. run return 0

execute align xyz run summon minecraft:marker ~ ~ ~ {Tags:["ncmTRBlock"]}
data modify storage ncm:tr_tmp b set from entity @e[type=minecraft:marker,tag=ncmTRBlock,distance=..2,limit=1] Pos
kill @e[type=minecraft:marker,tag=ncmTRBlock,distance=..2]
execute store result score #qx ncmTR run data get storage ncm:tr_tmp b[0]
execute store result score #qy ncmTR run data get storage ncm:tr_tmp b[1]
execute store result score #qz ncmTR run data get storage ncm:tr_tmp b[2]

# Same block as before
execute if score #qx ncmTR = @s ncmTRBlockX if score #qy ncmTR = @s ncmTRBlockY if score #qz ncmTR = @s ncmTRBlockZ unless score #c10 ncmTR matches 0 run return 0
scoreboard players operation @s ncmTRBlockX = #qx ncmTR
scoreboard players operation @s ncmTRBlockY = #qy ncmTR
scoreboard players operation @s ncmTRBlockZ = #qz ncmTR

# Roll the sections around
scoreboard players operation #x0 ncmTR = #qx ncmTR
scoreboard players remove #x0 ncmTR 6
scoreboard players operation #x0 ncmTR /= #16 ncmTR
scoreboard players operation #x1 ncmTR = #qx ncmTR
scoreboard players add #x1 ncmTR 6
scoreboard players operation #x1 ncmTR /= #16 ncmTR
scoreboard players operation #X ncmTR = #x0 ncmTR
execute store result storage ncm:tr_tmp s.cx int 16 run scoreboard players get #X ncmTR
scoreboard players operation #y0 ncmTR = #qy ncmTR
scoreboard players remove #y0 ncmTR 6
scoreboard players operation #y0 ncmTR /= #16 ncmTR
scoreboard players operation #y1 ncmTR = #qy ncmTR
scoreboard players add #y1 ncmTR 6
scoreboard players operation #y1 ncmTR /= #16 ncmTR
scoreboard players operation #Y ncmTR = #y0 ncmTR
execute store result storage ncm:tr_tmp s.l int 1 run scoreboard players get #Y ncmTR
scoreboard players operation #z0 ncmTR = #qz ncmTR
scoreboard players remove #z0 ncmTR 6
scoreboard players operation #z0 ncmTR /= #16 ncmTR
scoreboard players operation #z1 ncmTR = #qz ncmTR
scoreboard players add #z1 ncmTR 6
scoreboard players operation #z1 ncmTR /= #16 ncmTR
scoreboard players operation #Z ncmTR = #z0 ncmTR
execute store result storage ncm:tr_tmp s.cz int 16 run scoreboard players get #Z ncmTR
function ncm:checks/net/util/tr_roll with storage ncm:tr_tmp s

# Place ores
scoreboard players set #n ncmTR 0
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

execute if data storage ncm:tabularasa l[0] run function ncm:checks/net/util/tr_save with storage ncm:tabularasa l[0]
