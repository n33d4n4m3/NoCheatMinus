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
# For:      This listener waits for movement-related events, collects data and fires the associated functions. (TODO: Replace this with a VE event)
# Fires:    /
# Author:   n33d4n4m3
# ...

# Determine the last location where the player was onground.
execute as @a if score @s ncmPlayerData.isSleeping matches 1 run scoreboard players set @s ncmPlayerIsInBed 1

execute as @e[type=minecraft:player] run scoreboard players set @s ncmAirAround 1
execute as @e[type=minecraft:player] at @s unless block ~ ~ ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~ ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~1 ~-1 #air run scoreboard players set @s ncmAirAround 0

execute as @e[type=minecraft:player] at @s unless block ~1 ~1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~ ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~1 ~-1 #air run scoreboard players set @s ncmAirAround 0

execute as @e[type=minecraft:player] at @s unless block ~-1 ~1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~ ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~1 ~-1 #air run scoreboard players set @s ncmAirAround 0

execute as @e[type=minecraft:player] at @s unless block ~ ~0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~ ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~-0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~ ~0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0

execute as @e[type=minecraft:player] at @s unless block ~1 ~0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~ ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~-0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~1 ~0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0

execute as @e[type=minecraft:player] at @s unless block ~-1 ~0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~ ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-0.1 ~ #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~ ~-0.1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~-0.1 ~1 #air run scoreboard players set @s ncmAirAround 0
execute as @e[type=minecraft:player] at @s unless block ~-1 ~0.1 ~-1 #air run scoreboard players set @s ncmAirAround 0




execute as @a if score DataHolder ncmBlockMode matches 1 run scoreboard players add @s ncmTicksSinceLastMovementViolation 1
# Setback for TickStride
execute as @a if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 store result score @s ncmTSSetbackX if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.x100
execute as @a if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 store result score @s ncmTSSetbackY if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.y100
execute as @a if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 store result score @s ncmTSSetbackZ if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.z100
execute as @a unless score @s ncmTSSetbackX matches -999999999..999999999 store result score @s ncmTSSetbackX if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.x100
execute as @a unless score @s ncmTSSetbackY matches -999999999..999999999 store result score @s ncmTSSetbackY if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.y100
execute as @a unless score @s ncmTSSetbackZ matches -999999999..999999999 store result score @s ncmTSSetbackZ if score DataHolder ncmBlockMode matches 1 run scoreboard players get @s ncmPlayerData.z100


# Setback for SurvivalFly
execute as @a if predicate ncm:is_on_ground if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 at @s unless score @s ncmAirAround matches 1.. if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastXOnGrd run scoreboard players get @s ncmPlayerData.x
execute as @a if predicate ncm:is_on_ground if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 at @s unless score @s ncmAirAround matches 1.. if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastYOnGrd run scoreboard players get @s ncmPlayerData.y
execute as @a if predicate ncm:is_on_ground if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 at @s unless score @s ncmAirAround matches 1.. if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastZOnGrd run scoreboard players get @s ncmPlayerData.z
execute as @a if predicate ncm:is_on_ground if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 at @s unless score @s ncmAirAround matches 1.. if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastRotYOnGrd run scoreboard players get @s ncmPlayerData.yaw
execute as @a if predicate ncm:is_on_ground if score @s ncmTicksSinceLastMovementViolation >= DataHolder ncmc_bs_fl_59 at @s unless score @s ncmAirAround matches 1.. if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastRotXOnGrd run scoreboard players get @s ncmPlayerData.pitch
execute as @a unless score @s ncmLastXOnGrd matches -999999999..999999999 at @s if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastXOnGrd run scoreboard players get @s ncmPlayerData.x
execute as @a unless score @s ncmLastYOnGrd matches -999999999..999999999 at @s if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastYOnGrd run scoreboard players get @s ncmPlayerData.y
execute as @a unless score @s ncmLastZOnGrd matches -999999999..999999999 at @s if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastZOnGrd run scoreboard players get @s ncmPlayerData.z
execute as @a unless score @s ncmLastRotYOnGrd matches -999999999..999999999 at @s if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastRotYOnGrd run scoreboard players get @s ncmPlayerData.yaw
execute as @a unless score @s ncmLastRotXOnGrd matches -999999999..999999999 at @s if score DataHolder ncmBlockMode matches 1 store result score @s ncmLastRotXOnGrd run scoreboard players get @s ncmPlayerData.pitch
