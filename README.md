# Science Overload
### *Because why stop at purple?*

A Factorio Space Age mod that adds 5 infinite researches combining all base science packs with increasing combinations of planet-specific science packs. Designed for megabase builders who want to benchmark and stress-test their full science production chains.

## Researches

All researches require the 7 base science packs (automation, logistic, military, chemical, production, utility, space) plus the planet-specific packs listed below.

| Research | Planet Packs | Prerequisites |
|----------|-------------|---------------|
| **Volcanic Vigour** — *"The heat is on"* | Vulcanus | Metallurgic Science Pack 1 |
| **Galvanic Grit** — *"Electrifyingly stubborn"* | Vulcanus + Fulgora | Volcanic Vigour, Electromagnetic Science Pack 1 |
| **Fermenting Fury** — *"A spicy, shocking, biological mess"* | Vulcanus + Fulgora + Gleba | Galvanic Grit, Agricultural Science Pack 1 |
| **Absolute Ambition** — *"All four planets, no excuses"* | Vulcanus + Fulgora + Gleba + Aquilo | Fermenting Fury, Cryogenic Science Pack 1 |
| **Arctic Arc** — *"Frozen lightning from a volcano"* | Vulcanus + Fulgora + Aquilo | Galvanic Grit, Cryogenic Science Pack 1 |


## Research Cost Formula

All researches use the classic infinite research formula:

```
2^(L-1) × 1000 science packs per level
```

| Level | Cost per level | Cumulative |
|-------|---------------|------------|
| 1 | 1,000 | 1,000 |
| 5 | 16,000 | 31,000 |
| 10 | 512,000 | 1,023,000 |
| 15 | 16,384,000 | 32,767,000 |
| 20 | 524,288,000 | 1,048,575,000 |

Practically infinite — most megabases will plateau somewhere around level 15–20 depending on science production capacity.

## Purpose

These researches have **no in-game effects**. The mod exists purely to give megabase builders a science sink that requires all science packs simultaneously, making it useful for:

- Benchmarking total science throughput
- Stress testing full production chains
- Identifying bottlenecks across all planets
- Satisfying the need to always be researching something

## Requirements

- Factorio 2.0
- Space Age DLC

## License

MIT