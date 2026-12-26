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
# Description: This function reads the data of a player into scores (once per tick).
# Author:      n33d4n4m3
# ...

data modify storage ncm:playerdata player set from entity @s

execute store result score @s ncmPlayerData.x run data get storage ncm:playerdata player.Pos[0]
execute store result score @s ncmPlayerData.x100 run data get storage ncm:playerdata player.Pos[0] 100
execute store result score @s ncmPlayerData.x1000 run data get storage ncm:playerdata player.Pos[0] 1000
execute store result score @s ncmPlayerData.y run data get storage ncm:playerdata player.Pos[1]
execute store result score @s ncmPlayerData.y100 run data get storage ncm:playerdata player.Pos[1] 100
execute store result score @s ncmPlayerData.y1000 run data get storage ncm:playerdata player.Pos[1] 1000
execute store result score @s ncmPlayerData.y100000 run data get storage ncm:playerdata player.Pos[1] 100000
execute store result score @s ncmPlayerData.z run data get storage ncm:playerdata player.Pos[2]
execute store result score @s ncmPlayerData.z100 run data get storage ncm:playerdata player.Pos[2] 100
execute store result score @s ncmPlayerData.z1000 run data get storage ncm:playerdata player.Pos[2] 1000
execute store result score @s ncmPlayerData.yaw run data get storage ncm:playerdata player.Rotation[0]
execute store result score @s ncmPlayerData.yaw100 run data get storage ncm:playerdata player.Rotation[0] 100
execute store result score @s ncmPlayerData.yaw1000 run data get storage ncm:playerdata player.Rotation[0] 1000
execute store result score @s ncmPlayerData.pitch run data get storage ncm:playerdata player.Rotation[1]
execute store result score @s ncmPlayerData.pitch100 run data get storage ncm:playerdata player.Rotation[1] 100
execute store result score @s ncmPlayerData.pitch1000 run data get storage ncm:playerdata player.Rotation[1] 1000
execute store result score @s ncmPlayerData.motionY run data get storage ncm:playerdata player.Motion[1]
execute store result score @s ncmPlayerData.motionY1000 run data get storage ncm:playerdata player.Motion[1] 1000
execute store result score @s ncmPlayerData.sleepTimer run data get storage ncm:playerdata player.SleepTimer
execute store result score @s ncmPlayerData.fallFlying run data get storage ncm:playerdata player.FallFlying
execute store result score @s ncmPlayerData.fire run data get storage ncm:playerdata player.Fire
execute store result score @s ncmPlayerData.deathTime run data get storage ncm:playerdata player.DeathTime
execute store result score @s ncmPlayerData.foodLevel run data get storage ncm:playerdata player.foodLevel
execute store result score @s ncmPlayerData.fallDistance10 run data get storage ncm:playerdata player.fall_distance 10
execute store result score @s ncmPlayerData.impulseGrace run data get storage ncm:playerdata player.current_impulse_context_reset_grace_time
execute store result score @s ncmPlayerData.sharpness run data get storage ncm:playerdata player.SelectedItem.components."minecraft:enchantments"."minecraft:sharpness"
execute store result score @s ncmPlayerData.bane run data get storage ncm:playerdata player.SelectedItem.components."minecraft:enchantments"."minecraft:bane_of_arthropods"
execute store result score @s ncmPlayerData.smite run data get storage ncm:playerdata player.SelectedItem.components."minecraft:enchantments"."minecraft:smite"
execute store result score @s ncmPlayerData.depthStrider run data get storage ncm:playerdata player.equipment.feet.components."minecraft:enchantments"."minecraft:depth_strider"

execute store success score @s ncmPlayerData.isSleeping run data get storage ncm:playerdata player.sleeping_pos
execute store result score @s ncmPlayerData.isFlying run data get storage ncm:playerdata player.abilities.flying

data remove storage ncm:playerdata player
