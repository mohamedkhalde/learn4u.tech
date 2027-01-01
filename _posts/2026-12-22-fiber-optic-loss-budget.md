---
title: "Fiber Optic Loss Budget: A Simple Walkthrough"
topic: Fiber & Cabling
summary: >-
  Single-mode vs multimode, connector and splice losses, and how to check that a
  link will pass testing.
published: true
---
Before you approve a fibre backbone, check that the link loss stays inside the application's power budget.

## Loss budget formula

```
Link loss = (length × fiber attenuation) + (connector pairs × loss) + (splices × loss)
```

## Typical maximum values (ANSI/TIA-568)

| Component | Max loss |
| --------------------------- | --------- |
| Multimode @ 850 nm | 3.5 dB/km |
| Single-mode (inside plant) | 1.0 dB/km |
| Single-mode (outside plant) | 0.5 dB/km |
| Mated connector pair | 0.75 dB |
| Splice | 0.3 dB |

> **Example:** 300 m OM4 multimode, 2 connector pairs, 0 splices → 0.3 × 3.5 + 2 × 0.75 = 1.05 + 1.5 = **2.55 dB**.

## Single-mode or multimode?

- **Multimode (OM3/OM4)**: in-building backbones over shorter distances, with lower-cost optics.
- **Single-mode (OS2)**: campus and long-distance links, and future-proofing for higher speeds.

Always confirm the supported distance for the exact transceiver (for example 10GBASE-SR or LR) from its datasheet.