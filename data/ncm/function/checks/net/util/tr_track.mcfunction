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
# Description: This file starts a new search if a player enters another chunk.
# Author:      n33d4n4m3
# ...

scoreboard players operation #cx ncmTR = @s ncmPlayerData.x
scoreboard players operation #cx ncmTR /= #16 ncmTR
scoreboard players operation #cz ncmTR = @s ncmPlayerData.z
scoreboard players operation #cz ncmTR /= #16 ncmTR

# Chunks can load late.
execute if score #c40 ncmTR matches 0 unless entity @s[tag=ncmTRTodo] run scoreboard players set @s ncmTRRing 0
execute if score #c40 ncmTR matches 0 run tag @s add ncmTRTodo

execute if score #cx ncmTR = @s ncmTRChunkX if score #cz ncmTR = @s ncmTRChunkZ run return 0

# One chunk further: only the outer rings are new.
scoreboard players operation #dx ncmTR = #cx ncmTR
scoreboard players operation #dx ncmTR -= @s ncmTRChunkX
scoreboard players operation #dz ncmTR = #cz ncmTR
scoreboard players operation #dz ncmTR -= @s ncmTRChunkZ
scoreboard players remove @s ncmTRRing 1

# Teleport, too far.
execute unless score #dx ncmTR matches -1..1 run scoreboard players set @s ncmTRRing 0
execute unless score #dz ncmTR matches -1..1 run scoreboard players set @s ncmTRRing 0

# No score yet (new here).
execute unless score @s ncmTRChunkX = @s ncmTRChunkX run scoreboard players set @s ncmTRRing 0
execute unless score @s ncmTRRing matches 0.. run scoreboard players set @s ncmTRRing 0

scoreboard players operation @s ncmTRChunkX = #cx ncmTR
scoreboard players operation @s ncmTRChunkZ = #cz ncmTR
tag @s add ncmTRTodo
