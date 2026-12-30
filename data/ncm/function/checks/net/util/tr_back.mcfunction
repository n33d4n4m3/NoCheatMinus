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
# Description: This file rolls back deleted chunks until the time is up.
# Author:      n33d4n4m3
# ...

# Current chunk
$execute if score #job ncmTR matches 1 in minecraft:overworld positioned $(x) -64 $(z) run function ncm:checks/net/util/tr_undo
$execute if score #job ncmTR matches 2 in minecraft:overworld positioned $(x) -64 $(z) run function ncm:checks/net/util/tr_hold

execute store result score #ms ncmTR run stopwatch query ncm:tabularasa 1000
execute if score #ms ncmTR >= DataHolder ncmc_tr_1 run return 0
execute if score #rolled ncmTR matches 8.. run return 0

execute if score #job ncmTR matches 1 run return run function ncm:checks/net/util/tr_back with storage ncm:tr_tmp w

# Next chunk
execute if score #held ncmTR matches 1 run function ncm:checks/net/util/tr_free with storage ncm:tr_tmp w
execute if data storage ncm:tabularasa d[0] run scoreboard players set #job ncmTR 2
data modify storage ncm:tr_tmp w.z set from storage ncm:tabularasa d[-1]
data remove storage ncm:tabularasa d[-1]
data modify storage ncm:tr_tmp w.x set from storage ncm:tabularasa d[-1]
data remove storage ncm:tabularasa d[-1]
execute if score #job ncmTR matches 2 run return run function ncm:checks/net/util/tr_back with storage ncm:tr_tmp w

# Done
scoreboard players set DataHolder ncmcm_NETTR 0
scoreboard players set #done ncmTR 0
schedule function ncm:user/uninstall 1t
