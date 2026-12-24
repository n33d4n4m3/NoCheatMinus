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
# Description:   This file is responsible for checking if the player is above an active geyser.
# Author:        n33d4n4m3
# ...



execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=erupting] run scoreboard players set @s ncmFPBurst 30
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=erupting] run scoreboard players operation @s ncmFPBurst += @s ncmLastLatencyLevel
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=erupting] run scoreboard players set @s ncmMVMTSKnockbackExempt 80
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=erupting] run scoreboard players operation @s ncmMVMTSKnockbackExempt += @s ncmLastLatencyLevel
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=erupting] run scoreboard players set @s ncmMVMNFFPSourceNearby 1
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=continuous] run scoreboard players set @s ncmFPBurst 30
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=continuous] run scoreboard players operation @s ncmFPBurst += @s ncmLastLatencyLevel
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=continuous] run scoreboard players set @s ncmMVMTSKnockbackExempt 80
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=continuous] run scoreboard players operation @s ncmMVMTSKnockbackExempt += @s ncmLastLatencyLevel
execute if block ~ ~ ~ minecraft:potent_sulfur[potent_sulfur_state=continuous] run scoreboard players set @s ncmMVMNFFPSourceNearby 1

# A geyser reaches 6 blocks per water block above it (4 at most).
scoreboard players add @s ncmGeyserRange 1
execute unless score @s ncmGeyserRange matches 30.. unless block ~ ~ ~ #minecraft:blocks_motion_no_leaves positioned ~ ~-1 ~ run function ncm:checks/movement/util/geyser_ray
