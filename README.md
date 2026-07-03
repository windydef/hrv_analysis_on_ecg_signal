# Heart Rate Variability (HRV) Analysis of ECG Signals

A desktop application for **Heart Rate Variability** analysis from single-lead ECG, covering three analysis domains: **time domain**, **frequency domain**, and **nonlinear (Poincaré)**. Built with Embarcadero Delphi (Object Pascal) with a tabbed GUI.

The pipeline detects R-peaks from a filtered ECG, derives the RR-interval series, and computes standard HRV metrics against the Task Force (1996) reference ranges.

---

## Background

**Heart Rate Variability (HRV)** quantifies the variation in time between consecutive heartbeats (RR / NN intervals). It's used as a non-invasive proxy for autonomic nervous system regulation — sympathetic (SNS) vs. parasympathetic (PNS) balance.

ECG is preferred over PPG/blood-pressure methods for beat detection because the QRS complex gives a clean, unambiguous fiducial point, making it easier to exclude non-sinus beats.

### Frequency bands (Task Force 1996)

| Band | Range | Physiological association |
|---|---|---|
| ULF | < 0.003 Hz | Ultra-low frequency (long recordings only) |
| VLF | 0.003–0.04 Hz | Very low frequency |
| LF | 0.04–0.15 Hz | Baroreceptor activity; mixed sympathetic + parasympathetic |
| HF | 0.15–0.40 Hz | Respiratory sinus arrhythmia; parasympathetic (vagal) |

---

## Method / Pipeline

```
ECG (.txt)
   │
   ▼
Low Frequency Removal (LFR, order 17)   ← baseline-wander / trend removal
   │
   ▼
Moving Average (MAV, order 1)
   │
   ▼
QRS windowing (Hamming, scale 91, shift 27) → DFT → BPF design
   │
   ▼
Band-Pass Filter (pole-zero, θ=0.006 rad, r=0.795)
   │
   ▼
R-peak detection (Pan–Tompkins-style: derivative → squaring → MAV → thresholding)
   │
   ├── Time domain:      RR series → RMSSD, SDNN, SDANN, HRV histogram
   ├── Frequency domain: RR series → DFT → ULF/VLF/LF/HF power, LF/HF ratio
   └── Nonlinear:        Poincaré plot (RR[i] vs RR[i+1])
```

---

## Dataset & Processing Parameters

| Parameter | Value |
|---|---|
| Input format | `.txt` (loaded via *Open File*) |
| Samples | 21,600 |
| Sampling rate | 360 Hz |
| Duration | ~60 s |
| Downsampling | None (factor = 1) — see caveat |
| LFR order | 17 |
| MAV order | 1 |
| Hamming window | scale 91, shift 27 |
| BPF `θ` / `r` | 0.006 rad / 0.795 |

---

## Results Summary (from the report)

| Metric | Reported value | Normal (24h ref) | Report's interpretation |
|---|---|---|---|
| Heart rate | 74 bpm | — | — |
| R-peaks | 75 | — | — |
| RMSSD | 30.27 ms | 27 ± 12 | above normal |
| SDNN | 77.19 ms | 141 ± 39 | below normal |
| SDANN | 90.10 ms | 127 ± 35 | below normal |
| LF | 75.40 (n.u.) | 54 ± 4 | above normal |
| HF | 24.60 (n.u.) | 29 ± 3 | below normal |
| LF/HF | 3.26 | 1.75 ± 0.35 | elevated |

Report's conclusion: subject classified as quadrant 3 (high SNS / low PNS) on the Autonomic Balance Diagram, "not fully healthy," consistent across all three domains.

---

## Application Features

- Load ECG from `.txt` (Open File)
- Pre-processing: Low Frequency Removal (baseline wander), Moving Average
- QRS windowing (Hamming) + DFT for BPF design
- Pole-zero band-pass filter
- R-peak detection via derivative → squaring → MAV → thresholding
- Time-domain: RR analysis, RMSSD/SDNN/SDANN, HRV histogram, tachogram
- Frequency-domain: DFT spectral power (ULF/VLF/LF/HF), LF/HF ratio
- Nonlinear: Poincaré plot
- Autonomic Balance Diagram (9-quadrant) mapping from LF/HF

--- 

## Repository Structure

```
.
├── src/            # Delphi source (.pas, .dfm forms)
├── docs/           # Report and reference figures
└── README.md
```

---

## References

1. Task Force of the European Society of Cardiology and the North American Society of Pacing and Electrophysiology (1996). *Heart rate variability: standards of measurement, physiological interpretation, and clinical use.* Circulation, 93(5), 1043–1065. *(The report references this body for its parameter and normal-value tables; citation details added here should be verified against the original.)*
2. G. Pfurtscheller, F.H. Lopes da Silva (1999). *Event-related EEG/MEG synchronization and desynchronization: basic principles.* Clinical Neurophysiology, 110, 1842–1857.
3. G. Pfurtscheller (2001). *Functional brain imaging based on ERD/ERS.* Vision Research, 41, 1257–1260.
4. A.K.S. Firdaus et al. (2018). *Analisis Keunikan Fitur CWT yang Diekstrak dari Sinyal EEG terhadap 5 Indikator Pengendalian Kursi Roda BCI Menggunakan Metode Friedman.* NATURAL B, 4(4), 183–192.

---

## Authors

**Windy Deftia M**  
Created in: 2019

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)

Course: Non-Stationary Signal Analysis
Supervisor: Nada Fitrieyatul Hikmah, S.T., M.T.

---

## Disclaimer

This is an academic signal-processing exercise. HRV outputs here are **not** a clinical diagnosis and must not be used for medical decision-making.
