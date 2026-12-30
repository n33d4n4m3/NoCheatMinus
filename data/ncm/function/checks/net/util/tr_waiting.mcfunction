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
# Description: This file places the waiting ores of a section one by one.
# Author:      n33d4n4m3
# ...

$execute unless data storage ncm:tabularasa c."$(cx) $(cz)" in minecraft:overworld run data modify storage ncm:tabularasa c."$(cx) $(cz)" set from block $(cx) -64 $(cz) components."minecraft:custom_data"
$execute unless data storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)"[0] run return 0
$function ncm:checks/net/util/tr_place with storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)"[0]
$data remove storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)"[0]
$execute unless data storage ncm:tabularasa l[{cx:$(cx),cz:$(cz)}] run data modify storage ncm:tabularasa l append value {cx:$(cx),cz:$(cz)}
function ncm:checks/net/util/tr_waiting with storage ncm:tr_tmp s
