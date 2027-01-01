---
title: "DORI Explained: Choosing the Right CCTV Camera for Each Zone"
topic: CCTV
summary: "Detection, Observation, Recognition, Identification — what the pixel-density targets mean and how to calculate them from lens and sensor data."
---
Specifying a camera only by megapixels is one of the most common CCTV design mistakes. What actually matters is how many pixels land on the target at the distance you care about. The **DORI** model, defined in **IEC 62676-4**, gives you a common language for that.

## The four DORI levels

| Level | Pixel density | What the operator can do |
|---|---|---|
| Detection | 25 px/m | Tell that a person or vehicle is present |
| Observation | 62.5 px/m | See characteristic details, like clothing colour or activity |
| Recognition | 125 px/m | Tell whether the person is someone they've seen before |
| Identification | 250 px/m | Identify a person beyond reasonable doubt |

## Step 1: Field of view from the lens

The horizontal angle of view depends on the sensor width and the focal length:

```
HFOV = 2 × atan( sensor width ÷ (2 × focal length) )
```

For a varifocal lens, calculate the angle at both the wide and the tele end. The datasheet usually lists these values, so check your result against it.

## Step 2: Scene width at the target distance

```
Scene width (m) = 2 × D × tan( HFOV ÷ 2 )
```

## Step 3: Pixel density

```
Pixel density (px/m) = horizontal resolution ÷ scene width
```

> **Worked example:** A 2560-pixel-wide camera covering a 10 m wide scene gives 2560 ÷ 10 = 256 px/m, which meets Identification. At 20 m wide, the same camera gives 128 px/m, which only meets Recognition.

## Practical tips

- Define the **required DORI level per zone** before selecting cameras. Entrances usually need Identification, while perimeters and car parks often need only Detection or Observation.
- Manufacturer DORI distances assume ideal lighting. Allow a margin for night-time IR range and for WDR scenes.
- Check the **mounting height**. A steep tilt angle reduces useful face detail even when the pixel density is high.
- Always confirm your targets against the project specification and the local authority's requirements. These override generic guidance.
