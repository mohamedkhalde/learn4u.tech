---
title: "CCTV Storage & RAID: How to Size Your Recording Servers"
topic: CCTV
summary: "From bitrate to terabytes: daily storage per camera, retention days, RAID 5 vs RAID 6, parity and hot-spare disks."
---
Storage sizing is where small assumptions turn into big cost differences. Here's the logic, step by step.

## Step 1: Storage per camera per day

```
GB/day = Bitrate (Mbps) × 86,400 s ÷ 8 ÷ 1000
```

> **Example:** 4 Mbps × 86,400 = 345,600 Mb → ÷ 8 = 43,200 MB ≈ **43.2 GB/day**. For 30 days of retention, that's ≈ 1.3 TB per camera.

## Step 2: What drives the bitrate?

- Resolution and frame rate (fps)
- Codec: H.265 typically needs noticeably less bandwidth than H.264 for similar quality
- Scene complexity, motion, and night-time noise
- Recording mode: continuous, motion-based, or scheduled

Use the manufacturer's bitrate calculator with your real settings. Don't rely on a generic average.

## Step 3: Total raw capacity

```
Total = Σ (GB/day per camera) × retention days × (1 + safety margin)
```

## Step 4: RAID — usable vs raw capacity

| RAID | Usable capacity | Tolerates |
|---|---|---|
| RAID 5 | (N − 1) × disk size | 1 disk failure |
| RAID 6 | (N − 2) × disk size | 2 disk failures |
| RAID 10 | (N ÷ 2) × disk size | 1 disk per mirror pair |

### Parity vs hot spare

**Parity** is redundancy information spread across all the disks in the array. It uses the capacity of one disk (RAID 5) or two disks (RAID 6). A **hot spare** is a separate idle disk that automatically replaces a failed one and starts the rebuild. They are not the same thing, and a hot spare adds no usable capacity.

> **Example:** 16 bays × 12 TB in RAID 6 with 1 hot spare → 15 disks in the array → (15 − 2) × 12 = 156 TB usable (before file-system overhead and TB/TiB conversion).

## Checklist

- Retention days come from the specification. Confirm whether the period is continuous or event-based.
- Distribute cameras across servers by both storage *and* incoming throughput (Mbps).
- Plan for growth and failover (N+1) where required.
