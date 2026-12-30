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
# Description: This file loads a deleted chunk and the chunks around.
# Author:      n33d4n4m3
# ...

scoreboard players set #job ncmTR 0
scoreboard players set #held ncmTR 1
execute store success score #f4 ncmTR run forceload add ~ ~
execute unless block ~ ~ ~ minecraft:command_block run return 0
execute store success score #f0 ncmTR run forceload add ~-16 ~-16
execute store success score #f1 ncmTR run forceload add ~ ~-16
execute store success score #f2 ncmTR run forceload add ~16 ~-16
execute store success score #f3 ncmTR run forceload add ~-16 ~
execute store success score #f5 ncmTR run forceload add ~16 ~
execute store success score #f6 ncmTR run forceload add ~-16 ~16
execute store success score #f7 ncmTR run forceload add ~ ~16
execute store success score #f8 ncmTR run forceload add ~16 ~16
scoreboard players set #y ncmTR -4
scoreboard players set #job ncmTR 1
