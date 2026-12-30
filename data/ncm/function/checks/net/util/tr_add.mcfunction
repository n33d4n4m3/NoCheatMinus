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
# Description: This file adds an ore of a vein.
# Author:      n33d4n4m3
# ...

$scoreboard players set #a ncmTR $(x)
scoreboard players operation #a ncmTR += #vx ncmTR
execute store result storage ncm:tr_tmp e.x int 1 run scoreboard players get #a ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp m.cx int 16 run scoreboard players get #a ncmTR
$scoreboard players set #a ncmTR $(y)
scoreboard players operation #a ncmTR += #vy ncmTR
execute store result storage ncm:tr_tmp e.y int 1 run scoreboard players get #a ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp m.l int 1 run scoreboard players get #a ncmTR
$scoreboard players set #a ncmTR $(z)
scoreboard players operation #a ncmTR += #vz ncmTR
execute store result storage ncm:tr_tmp e.z int 1 run scoreboard players get #a ncmTR
scoreboard players operation #a ncmTR /= #16 ncmTR
execute store result storage ncm:tr_tmp m.cz int 16 run scoreboard players get #a ncmTR

# Roll back
execute if score DataHolder ncmcm_NETTR matches 2 run return run function ncm:checks/net/util/tr_place with storage ncm:tr_tmp e
function ncm:checks/net/util/tr_wait with storage ncm:tr_tmp m
