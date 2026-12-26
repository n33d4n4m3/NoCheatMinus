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
# Description: This function records the current tick of a player. Type and counter decide on where it is stored (before or after the flag).
# Author:      n33d4n4m3
# ...

# Hurt
scoreboard players set @s ncmReplayH 0
execute if score @s ncmReplayDamageTaken matches 1.. run scoreboard players set @s ncmReplayH 1

# Fire
scoreboard players set @s ncmReplayF 0
execute if score @s ncmPlayerData.fire matches -19.. run scoreboard players set @s ncmReplayF 1

# Movement
scoreboard players set @s ncmReplayM 0
execute if predicate ncm:e_is_sneaking run scoreboard players set @s ncmReplayM 1
execute if predicate ncm:is_sprinting unless predicate ncm:e_is_sneaking run scoreboard players set @s ncmReplayM 2
execute if score @s ncmPlayerData.fallFlying matches 1 run scoreboard players set @s ncmReplayM 3
execute if predicate ncm:is_swimming run scoreboard players set @s ncmReplayM 4
execute unless score @s ncmPlayerData.sleepTimer matches 0 run scoreboard players set @s ncmReplayM 5

$data modify storage ncm:record type set value "$(type)"
$execute store result storage ncm:record tick int 1 run scoreboard players get @s $(counter)
function ncm:replay/store with storage ncm:record
