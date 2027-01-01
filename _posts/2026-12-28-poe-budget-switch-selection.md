---
title: "PoE Budget & Switch Selection for ELV Systems"
topic: Networking
summary: "802.3af, at and bt explained, plus how to calculate the PoE budget and port count for cameras, APs and IP phones."
---
Cameras, access points, IP phones and intercom stations usually draw power from the switch. If you get the PoE budget wrong, devices reboot at night when the IR turns on.

## PoE standards

| Standard | Name | Power at switch (PSE) | Power at device (PD) |
|---|---|---|---|
| IEEE 802.3af | PoE | 15.4 W | 12.95 W |
| IEEE 802.3at | PoE+ | 30 W | 25.5 W |
| IEEE 802.3bt Type 3 | PoE++ | 60 W | 51 W |
| IEEE 802.3bt Type 4 | PoE++ | 90 W | 71.3 W |

## Calculating the budget

```
Required PoE budget = Σ (max power per device) × (1 + margin)
```

- Use the **maximum** consumption from the datasheet (with IR, heater or PTZ motors on), not the typical value.
- Compare against the switch's **total PoE budget**, not just the per-port rating.
- Keep a spare-port allowance for future devices, as the project specification requires.

## Port & uplink planning

- Count access ports per IDF/telecom room, then add spares.
- Check the uplink bandwidth: Σ camera bitrates per switch versus the 1G/10G uplink capacity.
- Copper horizontal runs are limited to 100 m channel length. Use fibre beyond that.
