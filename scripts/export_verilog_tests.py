import os
import numpy as np

os.makedirs("data", exist_ok=True)

X_test: np.ndarray = np.load("data/X_test.npy")
y_test: np.ndarray = np.load("data/y_test.npy")

num_samples: int = int(X_test.shape[0])
x_lines: list[str] = []
y_lines: list[str] = []

for i in range(num_samples):
    pixels: np.ndarray = X_test[i].astype(int)
    label: int = int(y_test[i])

    val_64: int = 0
    for bit_idx in range(64):
        if pixels[bit_idx] == 1:
            val_64 |= 1 << (63 - bit_idx)

    x_lines.append(f"{val_64:016x}")
    y_lines.append(f"{label:x}")

with open("data/test_x_all.hex", "w") as f:
    for line in x_lines:
        f.write(line + "\n")

with open("data/test_y_all.hex", "w") as f:
    for line in y_lines:
        f.write(line + "\n")

print(f"SUCCESS: Exported {num_samples} test images to 'data/test_x_all.hex' and 'data/test_y_all.hex'.")