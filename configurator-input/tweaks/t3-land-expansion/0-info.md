# T3 Land Expansion

Tyleno's rework of the T3/T4 and scavenger land units of all three factions: new names, rebalanced costs, health and weapons, and every unit wired into the T3 gantries. The successor of the three faction "Extra Units Rework" v2.0 files, rewritten as one compact tweak. Apex units and the aircraft gantries belong to separate tweaks.

# Current effect

**Armada**

- **Ratte** (`armrattet4`) — 40000 metal, 750000 energy, 110000 hp, speed 27. Heavy energy-fed plasma cannon: range 1050, 1500 dmg (400 vs commanders, 750 vs shields), 5 projectiles, 3000 E/shot.
- **Epic Pawn** (`armpwt4`) — 6000 metal, 22000 hp, speed 105. EMG range 525, 0.17 s reload, 210 dmg, 100 E/shot. Wreck 3000 metal.
- **Epic Tumbleweed** (`armvadert4`) — 12000 metal, 60000 hp, speed 45. Rolling bomb that detonates as an advanced fusion explosion; its self-destruct uses a copy of that explosion with 1.5× the area of effect (1920 → 2880) as its own weapon def `armvadert4_epicselfd` (falls back to the stock explosion if the definition can't be loaded).
- **Leviathan** (`armsupermauser`, new) — T3 hover siege dreadnought built from the Flying Epoch def with the battleship's model/script: 18000 metal, 500000 energy, 40000 hp, speed 36. Two siege cannon mounts: range 1850, 6.5 s reload, 1950 dmg (2925 vs shields), 4000 E/shot. Wreck 8000 / heap 4000.
- **Riot Titan** (`armbanthx`) — the heavy-shielded riot mech from the Riot Titan tweak, folded in (see that tweak's page for details).
- **Epic Recluse** (`armsptkt4`) — rocket range 1150, 7.2 s reload, 750 dmg, overrange 1325.
- **Mygalomorph** (`armmygalomorph`) — 38000 hp; plasma range 550 (125 / 65 dmg), lightning range 360 (35 dmg, spark range 90).
- **Nexus Terra** (`armdronecarryland`) — 3500 metal, 9000 hp, drone control radius 1400; surface gantries only.
- **Meatball** (`armmeatball`) — weapon slot 1 replaced by the mech cannon: range 1000, 0.5 s reload, 325 dmg; missile range 700, 150 vs air.
- **Assimilator** (`armassimilator`) — mobile AA escort: machinegun range 850, prefers air.
- All of the above are added to `armshltx`, `armshltxuw`, `armgant` and `armgantuw` (Nexus Terra: surface gantries only).

**Cortex**

- **Vesuvius** (`corves`) — 35000 metal, 650000 energy, 130000 hp, speed 24. Heavy plasma range 1000, 10500 dmg (4500 vs shields), 1500 E/shot; banisher 6 s reload; flamethrower range 450. Wreck 17500 / 8750.
- **Epic Grunt** (`corakt4`) — 7500 metal, 27000 hp, speed 84. Laser range 600, 0.1 s reload, 135 dmg (25 vs air), no energy per shot.
- **Tyrant** (`corsuperquaker`, new) — hover siege dreadnought: 20000 metal, 550000 energy, 45000 hp, speed 32. Siege cannon range 1700, 1600 dmg (2500 vs shields), 3500 E/shot; close-defense laser range 650, 350 dmg.
- **Core Hunter** (`corhunter`, new) — all-terrain missile mech: 12000 metal, 42000 hp, speed 65. Guided missiles range 500, 0.33 s reload, 650 dmg; shoulder AA range 700, 180 vs air.
- **Epic Karganeth** (`corkarganetht4`) — 14000 metal, 56000 hp, speed 36. Missiles range 850, 800 dmg; long-range AA range 1050, 750 vs air.
- **Thermite** (`corthermite`) — buildtime 150000, tech level 3.
- Vesuvius, Epic Grunt, Tyrant, Core Hunter and Epic Karganeth are added to `corgant` and `corgantuw`; Thermite to `corgant`.

**Legion**

- **Legion Breaker Bunker** (`legbunk`) — stock stats, only added to `leggant` (its rework was removed in 2.4).
- **Legion Arquebus Prime** (`legsrailt4`) — 21000 metal, 40000 hp, speed 31. Rail sniper: range 1750, 8 s reload, 28000 dmg (9000 vs commanders), no stockpile.
- **Legion Mukade Prime** (`legpede`) — 14000 metal, 45000 hp, speed 51. Rockets range 760 (burst 4, 520 dmg), rotary guns range 620 (burst 8, 65 dmg), railgun range 950, 1100 dmg.
- **Astraeus** (`legelrpcmech`) — 14500 metal, 280000 energy, 26000 hp, speed 27. Shock range 3100, accuracy 175, 12.5 s reload, 1250 dmg (1750 vs shields); cluster munition AoE 125, 160 dmg.
- **Epic Goblin** (`leggobt3`) — 4200 metal, 18000 hp, speed 90; semiauto 200 dmg. Wreck 2100 / 1050.
- All five are added to `leggant`.
- **Legion base T3 balance** — Shotgun Mech (`legeshotgunmech`) 6500 metal; Heat Ray Mech (`legeheatraymech`) weapon ranges 800 → 900 and 550 → 600.

## 2.5
- Epic Tumbleweed: self-destruct now uses its own copy of the advanced fusion self-destruct explosion with **1.5× area of effect** (new weapon def `armvadert4_epicselfd`; pcall-guarded with the stock explosion as fallback).
- Leviathan siege cannon range 2000 → **1850**; Tyrant siege cannon range 1850 → **1700** (both also set as max range).
- Otherwise a refactor only (helpers renamed, field names as locals): no other balance changes vs 2.4.

## 2.4
- Leviathan and Tyrant cost more (Leviathan 16000 → **18000** metal, 450000 → 500000 energy; Tyrant 18000 → **20000** metal, 500000 → 550000 energy; buildtimes +30000).
- Legion Breaker Bunker: rework removed, stock unit — only added to `leggant`.
- Astraeus (`legelrpcmech`) buffed: 14500 metal / 280000 energy / 26000 hp; shock range 3100, accuracy 225 → 175, damage 750 → **1250** (1750 vs shields); cluster munition 125 → 160.
- New Legion base T3 balance: Shotgun Mech 6500 metal, Heat Ray Mech ranges 800 → 900 / 550 → 600. (Tyleno's numbering skips 2.1–2.3.)

## 2.0
- First release on the site (Tyleno's file, only the header line gained a version/author): same content as the Armada, Cortex and Legion Extra Units Rework v2.0 files, rewritten as one compact tweak that fits a single `tweakdefs` slot.
