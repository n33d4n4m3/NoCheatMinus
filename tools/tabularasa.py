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
# Description: This script makes the tables of Net.TabulaRasa (checks/net/util/tr_table).
# Usage:       python3 tools/tabularasa.py <NoCheatMinus folder>
# Author:      n33d4n4m3
# ...

import math
import random
import shutil
import sys
from pathlib import Path

pack = Path(sys.argv[1])
table_folder = pack / "data/ncm/function/checks/net/util/tr_table"
table_path = "ncm:checks/net/util/tr_table"

SHAPES = 48 # Vein shapes per size
LUCK = 1.0 # Multiplier for all chances
SECTIONS = range(-4, 20) # y -64 to 319

# Vanilla values (26.4.1)
ORES = [
    {"name": "ore_coal_lower", "size": 17, "per_chunk": 20, "shape": "trapezoid", "min": 0, "max": 192},
    {"name": "ore_coal_upper", "size": 17, "per_chunk": 30, "shape": "uniform", "min": 136, "max": 319},
    {"name": "ore_copper", "size": 10, "per_chunk": 16, "shape": "trapezoid", "min": -16, "max": 112, "not_in": ["minecraft:dripstone_caves"]},
    {"name": "ore_copper_large", "size": 20, "per_chunk": 16, "shape": "trapezoid", "min": -16, "max": 112, "only_in": ["minecraft:dripstone_caves"]},
    {"name": "ore_diamond", "size": 4, "per_chunk": 7, "shape": "trapezoid", "min": -144, "max": 16},
    {"name": "ore_diamond_buried", "size": 8, "per_chunk": 4, "shape": "trapezoid", "min": -144, "max": 16},
    {"name": "ore_diamond_large", "size": 12, "per_chunk": 0.1111111111111111, "shape": "trapezoid", "min": -144, "max": 16},
    {"name": "ore_diamond_medium", "size": 8, "per_chunk": 2, "shape": "uniform", "min": -64, "max": -4},
    {"name": "ore_emerald", "size": 3, "per_chunk": 100, "shape": "trapezoid", "min": -16, "max": 480, "only_in": ["minecraft:cherry_grove", "minecraft:frozen_peaks", "minecraft:grove", "minecraft:jagged_peaks", "minecraft:meadow", "minecraft:snowy_slopes", "minecraft:stony_peaks", "minecraft:windswept_forest", "minecraft:windswept_gravelly_hills", "minecraft:windswept_hills"]},
    {"name": "ore_gold", "size": 9, "per_chunk": 4, "shape": "trapezoid", "min": -64, "max": 32},
    {"name": "ore_gold_extra", "size": 9, "per_chunk": 50, "shape": "uniform", "min": 32, "max": 256, "only_in": ["minecraft:badlands", "minecraft:eroded_badlands", "minecraft:wooded_badlands"]},
    {"name": "ore_gold_lower", "size": 9, "per_chunk": 0.5, "shape": "uniform", "min": -64, "max": -48},
    {"name": "ore_iron_middle", "size": 9, "per_chunk": 10, "shape": "trapezoid", "min": -24, "max": 56},
    {"name": "ore_iron_small", "size": 4, "per_chunk": 10, "shape": "uniform", "min": -64, "max": 72},
    {"name": "ore_iron_upper", "size": 9, "per_chunk": 90, "shape": "trapezoid", "min": 80, "max": 384},
    {"name": "ore_lapis", "size": 7, "per_chunk": 2, "shape": "trapezoid", "min": -32, "max": 32},
    {"name": "ore_lapis_buried", "size": 7, "per_chunk": 4, "shape": "uniform", "min": -64, "max": 64},
    {"name": "ore_redstone", "size": 8, "per_chunk": 4, "shape": "uniform", "min": -64, "max": 15},
    {"name": "ore_redstone_lower", "size": 8, "per_chunk": 8, "shape": "trapezoid", "min": -96, "max": -32},
]


def write_table(name, lines):
    file = table_folder / (name + ".mcfunction")
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text("\n".join(lines) + "\n")


def height_chances(ore):
    lowest = ore["min"]
    highest = ore["max"]
    chances = {}

    if ore["shape"] == "uniform":
        for y in range(lowest, highest + 1):
            chances[y] = 1 / (highest - lowest + 1)
        return chances

    # Trapezoid (like two dice)
    dice1 = (highest - lowest) // 2
    dice2 = highest - lowest - dice1
    combinations = (dice1 + 1) * (dice2 + 1)
    for a in range(dice1 + 1):
        for b in range(dice2 + 1):
            y = lowest + a + b
            chances[y] = chances.get(y, 0) + 1 / combinations
    return chances


# Four parts per section, four blocks each
def part_chances(chances, section):
    parts = []
    for part in range(4):
        bottom = section * 16 + part * 4
        total = 0
        for y in range(bottom, bottom + 4):
            total += chances.get(y, 0)
        parts.append(total)
    return parts


def height_table(ore, section, parts):
    lines = ["execute store result score #a ncmTR run random value 0..9999"]
    start = 0
    for part in range(4):
        end = start + round(parts[part] / sum(parts) * 10000)
        if part == 3:
            end = 10000
        if end > start:
            bottom = section * 16 + part * 4
            lines.append(f"execute if score #a ncmTR matches {start}..{end - 1} store result score #vy ncmTR run random value {bottom}..{bottom + 3}")
        start = end
    lines.append(f"function {table_path}/vein/{ore['name']}")
    return lines


def position_table(ore):
    name = ore["name"]
    block = name.split("_")[1]
    lines = []
    for axis in ["x", "z"]:
        lines.append(f"execute store result score #v{axis} ncmTR run random value 0..15")
        lines.append(f"scoreboard players operation #v{axis} ncmTR += #b{axis} ncmTR")
    for axis in ["x", "y", "z"]:
        lines.append(f"execute store result storage ncm:tr_tmp v.{axis} int 1 run scoreboard players get #v{axis} ncmTR")
    lines.append(f"execute store result storage ncm:tr_tmp v.i int 1 run random value 0..{SHAPES - 1}")
    lines.append(f'data modify storage ncm:tr_tmp e.o set value "{block}"')
    lines.append(f"function {table_path}/vein/{name}_go with storage ncm:tr_tmp v")
    return lines


def biome_table(ore):
    position = "$execute in minecraft:overworld positioned $(x) $(y) $(z)"
    run_shape = f"run function {table_path}/shape{ore['size']}/$(i)"

    if "only_in" in ore:
        lines = []
        for biome in ore["only_in"]:
            lines.append(f"{position} if biome ~ ~ ~ {biome} {run_shape}")
        return lines

    line = position
    for biome in ore.get("not_in", []):
        line += f" unless biome ~ ~ ~ {biome}"
    return [f"{line} {run_shape}"]


# Same as in vanilla: balls along a line
def make_shape(size, rng):
    angle = rng.random() * math.pi
    length = size / 8
    start_x = math.sin(angle) * length
    start_y = rng.randrange(3) - 2
    start_z = math.cos(angle) * length
    end_x = -start_x
    end_y = rng.randrange(3) - 2
    end_z = -start_z

    blocks = set()
    for i in range(size):
        progress = i / size
        x = start_x + (end_x - start_x) * progress
        y = start_y + (end_y - start_y) * progress
        z = start_z + (end_z - start_z) * progress
        thickness = rng.random() * size / 16
        radius = ((math.sin(math.pi * progress) + 1) * thickness + 1) / 2
        blocks.update(blocks_in_ball(x, y, z, radius))
    return sorted(blocks)


def blocks_in_ball(x, y, z, radius):
    blocks = []
    for block_x in range(math.floor(x - radius), math.floor(x + radius) + 1):
        for block_y in range(math.floor(y - radius), math.floor(y + radius) + 1):
            for block_z in range(math.floor(z - radius), math.floor(z + radius) + 1):
                dx = block_x + 0.5 - x
                dy = block_y + 0.5 - y
                dz = block_z + 0.5 - z
                if dx ** 2 + dy ** 2 + dz ** 2 < radius ** 2:
                    blocks.append((block_x, block_y, block_z))
    return blocks


def average_blocks(shapes):
    total = 0
    for shape in shapes:
        total += len(shape)
    return total / len(shapes)


# Best of 60 sets (closest to the average)
def make_shapes(size, rng):
    all_shapes = []
    for _ in range(SHAPES * 60):
        all_shapes.append(make_shape(size, rng))
    average = average_blocks(all_shapes)

    best = None
    best_difference = None
    for i in range(0, len(all_shapes), SHAPES):
        shapes = all_shapes[i:i + SHAPES]
        difference = abs(average_blocks(shapes) - average)
        if best is None or difference < best_difference:
            best = shapes
            best_difference = difference
    return best


def shape_table(blocks):
    if not blocks:
        return ["return 0"]
    lines = []
    for x, y, z in blocks:
        lines.append(f"execute positioned ~{x} ~{y} ~{z} if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {{x:{x},y:{y},z:{z}}}")
    return lines


# Remove the old tables
shutil.rmtree(table_folder, ignore_errors=True)

# Veins
section_lines = {}
for section in SECTIONS:
    section_lines[section] = []

for ore in ORES:
    name = ore["name"]
    tries = math.ceil(ore["per_chunk"])
    chances = height_chances(ore)

    for section in SECTIONS:
        parts = part_chances(chances, section)
        if sum(parts) == 0:
            continue

        chance = min(1, LUCK * ore["per_chunk"] / tries * sum(parts))
        for _ in range(tries):
            section_lines[section].append(f'execute if predicate {{type:"minecraft:random_chance",chance:{chance:.6f}}} run function {table_path}/vein/{name}{section}')
        write_table(f"vein/{name}{section}", height_table(ore, section, parts))

    write_table(f"vein/{name}", position_table(ore))
    write_table(f"vein/{name}_go", biome_table(ore))

# Sections
for section in SECTIONS:
    write_table(f"section/y{section}", section_lines[section])

# Shapes
sizes = set()
for ore in ORES:
    sizes.add(ore["size"])

rng = random.Random(4711)
for size in sorted(sizes):
    shapes = make_shapes(size, rng)
    for i in range(SHAPES):
        write_table(f"shape{size}/{i}", shape_table(shapes[i]))

print("Done.")
