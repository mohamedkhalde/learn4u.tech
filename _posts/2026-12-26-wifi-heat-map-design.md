---
title: "Designing Wi-Fi Heat Maps That Match Reality"
topic: Wi-Fi
summary: "Indoor vs outdoor, wall materials, RSSI and SNR targets — what to get right before you place a single access point."
---
A predictive heat map is only as good as the inputs you give it. Most bad designs come from a wrong environment model, not from the wrong AP.

## 1. Choose the right environment

Indoor and outdoor APs have different antennas, power levels and mounting conditions. Model them separately, and select an outdoor-rated AP (with a suitable IP rating) for external areas.

## 2. Model the walls correctly

Wall type and thickness drive attenuation. Typical relative behaviour:

| Material | Relative attenuation |
|---|---|
| Glass / drywall | Low |
| Brick / block | Medium |
| Reinforced concrete | High |
| Metal / elevator shafts | Very high |

Exact dB values depend on frequency and construction, so use the values from your planning tool's library or from on-site measurement.

## 3. Design targets

- Primary coverage commonly targets around **−67 dBm** for voice/video-grade service, but follow your project specification.
- Keep a healthy SNR (≈ 25 dB is a common target for high-performance use).
- Plan for **capacity** (users per AP), not only coverage.
- Use 5 GHz/6 GHz for capacity and plan channels to minimise co-channel interference.

## 4. Validate

After installation, carry out a post-installation survey and compare the result with the predictive model.
