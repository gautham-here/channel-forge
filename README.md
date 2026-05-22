# Channel Forge

A modular MATLAB-based 5G NR wireless PHY research framework for studying:

- Wireless channel models
- Channel distortion effects
- Channel estimation
- Equalization techniques
- OFDM systems
- MIMO communication
- Beamforming
- Machine Learning based equalization

---

# Project Goals

Channel Forge is designed to provide:

- Educational understanding of wireless communication systems
- Research-grade PHY simulations
- BER and performance benchmarking
- Visualization of wireless channel effects
- Comparison between classical and ML-based equalizers

---

# Implemented Features

## Phase 1
- AWGN Channel
- QPSK Modulation/Demodulation
- BER Analysis

## Phase 2
- Rayleigh Fading Channel
- Rician Fading Channel
- ZF Equalization
- MMSE Equalization
- Channel Response Visualization
- Constellation Visualization

---

# Planned Features

## Phase 3
- OFDM Transmitter/Receiver
- FFT/IFFT
- Cyclic Prefix
- Pilot-based Channel Estimation
- Frequency Selective Fading

## Phase 4
- MIMO Systems
- Alamouti STBC
- Spatial Multiplexing
- Beamforming

## Phase 5
- CNN Equalizer
- LSTM Equalizer
- Transformer Equalizer
- AI-based Channel Estimation

---

# Folder Structure

```text
channel-forge/
│
├── channels/
├── equalization/
├── estimation/
├── experiments/
├── metrics/
├── modulation/
├── visualization/
├── config/
├── results/
├── docs/
└── ml/
```

---

# Current Experiments

| Experiment | Description |
|---|---|
| AWGN Baseline | BER vs SNR in AWGN |
| Rayleigh ZF/MMSE | Equalization under Rayleigh fading |
| Rician ZF/MMSE | Equalization under Rician fading |

---

# Key Wireless Concepts Covered

- Path Loss
- Multipath Fading
- Delay Spread
- Doppler Shift
- Frequency Selective Fading
- ISI
- OFDM
- MIMO
- Channel Estimation
- Equalization

---

# Example Results

The framework generates:

- BER curves
- Constellation diagrams
- Channel magnitude response
- Channel phase response
- Runtime statistics

---

# Installation

## Clone Repository

```bash
git clone https://github.com/gautham-here/channel-forge.git
```

---

# Run Project

Open MATLAB and run:

```matlab
main
```

---

# Results

Generated outputs are automatically stored in:

```text
results/
```

Including:

```text
results/figures/
results/metrics/
results/logs/
```

---

# Research Applications

Channel Forge can be used for:

- Wireless communication education
- PHY layer research
- Equalization benchmarking
- OFDM experimentation
- ML-based receiver research

---

# License

MIT License