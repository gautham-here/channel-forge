# Channel Forge Architecture

# Overview

Channel Forge follows a modular PHY-layer simulation architecture.

The framework separates:

- Signal generation
- Channel effects
- Estimation
- Equalization
- Metrics
- Visualization

This allows easy experimentation with different wireless systems.

---

# High-Level Pipeline

```text
Bits
 ↓
Modulation
 ↓
Channel
 ↓
Distortions
 ↓
Channel Estimation
 ↓
Equalization
 ↓
Demodulation
 ↓
Metrics
 ↓
Visualization
```

---

# Core Modules

## Modulation

Responsible for:
- QPSK mapping
- Symbol generation
- Future modulation schemes

Location:
```text
modulation/
```

---

## Channels

Implements:
- AWGN
- Rayleigh fading
- Rician fading
- Future frequency-selective channels

Location:
```text
channels/
```

---

## Equalization

Implements:
- Zero Forcing (ZF)
- MMSE
- Future ML equalizers

Location:
```text
equalization/
```

---

## Estimation

Implements:
- Perfect CSI
- Future LS/MMSE estimators
- Pilot estimation

Location:
```text
estimation/
```

---

## OFDM

Future implementation:
- FFT/IFFT
- Cyclic Prefix
- Pilot insertion
- Subcarrier allocation

Location:
```text
ofdm/
```

---

## MIMO

Future implementation:
- Alamouti coding
- Spatial multiplexing
- Beamforming

Location:
```text
mimo/
```

---

## Machine Learning

Future implementation:
- CNN equalizers
- LSTM equalizers
- Transformer equalizers

Location:
```text
ml/
```

---

# Data Flow

```text
Transmitter
    ↓
Wireless Channel
    ↓
Receiver
    ↓
BER Evaluation
    ↓
Performance Visualization
```

---

# Design Philosophy

The framework emphasizes:

- Modularity
- Reusability
- Research scalability
- PHY realism
- Visualization quality

---

# Experiment Design

Each experiment is self-contained:

```text
experiments/
```

Each experiment:
- Initializes configuration
- Runs simulation
- Computes metrics
- Generates plots
- Exports results

---

# Result Management

Results are automatically organized into:

```text
results/
```

Including:
- figures/
- metrics/
- logs/
- exported_data/

---

# Future Expansion

The architecture supports:
- 5G NR PHY research
- OFDM studies
- MIMO beamforming
- AI-based receivers
- Adaptive modulation
- Reinforcement learning equalizers
