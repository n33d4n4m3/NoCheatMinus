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
# Description: This file places an ore that fits the stone.
# Author:      n33d4n4m3
# ...

$execute in minecraft:overworld positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:stone_ore_replaceables run return run setblock ~ ~ ~ minecraft:$(o)_ore strict
$execute in minecraft:overworld positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:deepslate_ore_replaceables run return run setblock ~ ~ ~ minecraft:deepslate_$(o)_ore strict

# Tuff
$scoreboard players set #a ncmTR $(y)
$execute if score #a ncmTR matches 4.. in minecraft:overworld positioned $(x) $(y) $(z) if block ~ ~ ~ minecraft:tuff run return run setblock ~ ~ ~ minecraft:$(o)_ore strict
$execute in minecraft:overworld positioned $(x) $(y) $(z) if block ~ ~ ~ minecraft:tuff run setblock ~ ~ ~ minecraft:deepslate_$(o)_ore strict
