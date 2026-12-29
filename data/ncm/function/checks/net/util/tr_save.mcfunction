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
# Description: This file saves the changed notes.
# Author:      n33d4n4m3
# ...

$execute in minecraft:overworld if block $(cx) -64 $(cz) minecraft:command_block run data modify block $(cx) -64 $(cz) components."minecraft:custom_data" set from storage ncm:tabularasa c."$(cx) $(cz)"
data remove storage ncm:tabularasa l[0]
execute if data storage ncm:tabularasa l[0] run function ncm:checks/net/util/tr_save with storage ncm:tabularasa l[0]
