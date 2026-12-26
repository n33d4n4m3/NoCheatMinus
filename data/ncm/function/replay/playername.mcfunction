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
# Description:  This function writes the name of a player to the storage.
# Author:       n33d4n4m3
# ...

summon item_display ~ ~ ~ {Tags:["ncm.playerName"]}
loot replace entity @n[type=item_display,tag=ncm.playerName] contents loot ncm:drop_player_head
data remove storage ncm:record name
data modify storage ncm:record name set from entity @n[type=item_display,tag=ncm.playerName] item.components.minecraft:profile.name
kill @e[type=item_display,tag=ncm.playerName]
