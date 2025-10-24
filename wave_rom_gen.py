
import sys
import os
import numpy as np


BIT_DEPTH = 16
ROM_ADDRS = 8

FILENAME = "wave_rom.mem"

def main():
    if sys.argv[1] is not None:
        print(f"{sys.argv[1]}")
        FILENAME = sys.argv[1]

    # erase contents of file if it exists
    if os.path.exists(FILENAME):
        open(FILENAME, "r+").close()

    # generate sine wave lookup table
    entries = 2 ** ROM_ADDRS
    lut = generate_sine(entries)

    # generate fixed-point data (signed two's complement)
    bits = BIT_DEPTH
    mask = (1 << bits) - 1
    max_pos = (1 << (bits - 1)) - 1
    min_neg = -(1 << (bits - 1))
    hex_digits = (bits + 3) // 4

    lut_float2fixed = np.rint(lut * max_pos).astype(np.int64)
    lut_clean = np.clip(lut_float2fixed, min_neg, max_pos) & mask
    hex_array = (lut_clean).astype(np.uint64)

    lines = [f"{int(hex_word):0{hex_digits}X}" for hex_word in hex_array]
 
    with open("wave_rom.mem", "w") as f:
        f.writelines(line + "\n" for line in lines)
    
    print(f"Wrote {FILENAME} ({entries} entries, {BIT_DEPTH}-bit)")


def generate_sine(size, amplitude=1.0, offset=0):
    radians = np.linspace(0, 2 * np.pi, size, endpoint=False)
    return amplitude * np.sin(radians) + offset


if __name__ == "__main__":
    main()
