
import os
import numpy as np


PCM_WIDTH = 16
ROM_DEPTH = 8

FILENAME = "wave_rom.mem"

def main():
    # erase contents of file
    if os.path.exists(FILENAME):
        open(FILENAME, "r+").close()

    with open("wave_rom.mem", "w+") as f:
        # write address
        f.write("@")
        for bit in range(PCM_WIDTH):
            f.write("0")
        f.write("\n")

        sine = generate_sine(PCM_WIDTH * (2 ** ROM_DEPTH))
        # write data
        for addr in range(ROM_DEPTH):
            f.write({sine[addr]}) # figure out sine lookup table generation


def generate_sine(size, amplitude=1.0, offset=0):
    radians = np.linspace(0, 2 * np.pi, size, endpoint=False)
    return amplitude * np.sin(radians) + offset


if __name__ == "__main__":
    main()
