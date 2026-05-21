# Channel Forge Architecture

Channel Forge follows a modular PHY-layer simulation architecture.

Core pipeline:

Bits
→ Modulation
→ OFDM/MIMO
→ Channel
→ Distortion
→ Estimation
→ Equalization
→ Detection
→ Metrics

All modules are independently extensible.