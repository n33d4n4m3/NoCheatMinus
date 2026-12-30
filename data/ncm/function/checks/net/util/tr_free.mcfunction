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
# Description: This file unloads the chunks again.
# Author:      n33d4n4m3
# ...

# Not finished yet
execute if score #job ncmTR matches 1 run data modify storage ncm:tabularasa d append from storage ncm:tr_tmp w.x
execute if score #job ncmTR matches 1 run data modify storage ncm:tabularasa d append from storage ncm:tr_tmp w.z

# Only the own ones
$execute if score #f0 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~-16 ~-16
scoreboard players set #f0 ncmTR 0
$execute if score #f1 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~ ~-16
scoreboard players set #f1 ncmTR 0
$execute if score #f2 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~16 ~-16
scoreboard players set #f2 ncmTR 0
$execute if score #f3 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~-16 ~
scoreboard players set #f3 ncmTR 0
$execute if score #f4 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~ ~
scoreboard players set #f4 ncmTR 0
$execute if score #f5 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~16 ~
scoreboard players set #f5 ncmTR 0
$execute if score #f6 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~-16 ~16
scoreboard players set #f6 ncmTR 0
$execute if score #f7 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~ ~16
scoreboard players set #f7 ncmTR 0
$execute if score #f8 ncmTR matches 1 in minecraft:overworld positioned $(x) 0 $(z) run forceload remove ~16 ~16
scoreboard players set #f8 ncmTR 0
scoreboard players set #held ncmTR 0
scoreboard players set #job ncmTR 0
