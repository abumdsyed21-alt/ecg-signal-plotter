# ECG Signal Plotter — MATLAB

[![MATLAB](https://img.shields.io/badge/MATLAB-R2021a%2B-orange?logo=mathworks)](https://www.mathworks.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

A beginner-friendly MATLAB project that generates a synthetic ECG (Electrocardiogram) signal, adds Gaussian noise to it, and visualises both signals with clean dark-themed plots.

---

## 📁 Files

| File | Description |
|------|-------------|
| `main.m` | Entry point — run this to start |
| `generateECG.m` | Generates a synthetic ECG signal |
| `addNoise.m` | Adds Gaussian noise to the signal |
| `plotECG.m` | Plots clean and noisy signals |

---

## ▶️ How to Run

1. Open MATLAB
2. Navigate to this folder:
   ```matlab
   cd path/to/ecg-signal-plotter
   ```
3. Run:
   ```matlab
   main
   ```

No toolboxes required — uses only built-in MATLAB functions.

---

## 📊 Expected Output

A figure window with two plots:
- **Top:** Clean synthetic ECG signal (green) showing P, Q, R, S, T waves
- **Bottom:** The same ECG with Gaussian noise added (orange)

---

## 💡 Concepts Used

- Gaussian function to model ECG wave shapes
- `randn()` for white noise generation
- `subplot()` for multi-panel figures
- Modular MATLAB programming (one function per file)

---

## 👤 Author

**M.A. Sayeed**
GitHub: [@abumdsyed21-alt](https://github.com/abumdsyed21-alt)
