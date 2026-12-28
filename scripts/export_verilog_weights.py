import os
import numpy as np

os.makedirs("data", exist_ok=True)

weights: np.ndarray = np.load("models/weights.npy")  # Shape: (10, 64)
biases: np.ndarray = np.load("models/biases.npy")    # Shape: (10,)

assert weights.shape == (10, 64), f"Unexpected weights shape: {weights.shape}"
assert biases.shape == (10,), f"Unexpected biases shape: {biases.shape}"
assert np.all((weights >= -8) & (weights <= 7)), "Weights exceed 4-bit signed range!"
assert np.all((biases >= -128) & (biases <= 127)), "Biases exceed 8-bit signed range!"

# Export 80 rows (10 digits x 8 rows) of 8 packed 4-bit signed weights
weights_lines: list[str] = []
for digit in range(10):
    grid: np.ndarray = weights[digit].reshape(8, 8)
    for row in range(8):
        word_32: int = 0
        for col in range(8):
            w_val: int = int(grid[row, col])
            nibble: int = w_val & 0xF
            word_32 |= nibble << (4 * (7 - col))
        weights_lines.append(f"{word_32:08x}")

with open("data/weights_rom.hex", "w") as f:
    for line in weights_lines:
        f.write(line + "\n")

# Export 10 signed 8-bit biases
bias_lines: list[str] = []
for digit in range(10):
    b_val: int = int(biases[digit])
    byte_8: int = b_val & 0xFF
    bias_lines.append(f"{byte_8:02x}")

with open("data/biases_rom.hex", "w") as f:
    for line in bias_lines:
        f.write(line + "\n")

print("SUCCESS: Created 'data/weights_rom.hex' (80 rows) and 'data/biases_rom.hex' (10 biases).")
print(f"Check Digit 0 Row 0 weights : {weights[0].reshape(8, 8)[0]}")
print(f"Check Digit 0 Row 0 hex     : {weights_lines[0]}")
print(f"Check Digit 0 bias          : {int(biases[0])} (hex: {bias_lines[0]})")