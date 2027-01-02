# T3 Air Rework

An end-game air overhaul by Tyleno. Reworks a roster of T4/experimental aircraft into named apex units with rebalanced stats and weapons.

# Current effect

**Reworked aircraft**

- **Apex Flying Epoch** (`armfepocht4`) — 125000 metal, 150000 hp, speed 36, radar 2700, cruise alt 180. Ferret missiles (range 850, 500 vs air), flak (range 850), and two blue tachyon beam lances replacing the heavy/medium plasma (all five mounts kept): **Superheavy Tachyon Lance** (range 1500, 7500 dmg, 750 vs air, 1500 vs commanders, 4.5 s reload, 2500 E/shot; its mount only targets surface units) and **Tachyon Lance** (range 800, 1800 dmg, 350 vs air, 600 vs commanders, 2.5 s reload, 600 E/shot).
- **Grand Liche** (`armlichet4`, triple-salvo nuclear missile carrier) — 45000 metal, 700000 energy, 19000 hp, speed 180. Nuclear missile repurposed into a tracking MissileLauncher: range 850, burst 3, 15s reload, 800 AOE, 15000 dmg (3500 vs commanders, 2500 vs air).
- **Black Hydra** (`corfblackhyt4`, apex aerial battle fortress) — 145000 metal, 170000 hp, speed 42, cruise alt 180. "Death Star Superlaser" beam (range 1400, 24000 dmg, perfect accuracy, single projectile), heavy laser (1500 dmg), ferret missiles (750 vs air). Camerashake zeroed on all weapons.
- **Epic Dragon** (`corcrwt4`) — 75000 metal, 65000 hp, speed 105. Krow laser battery (12-round burst, 1500/2500 dmg), edragon missiles (225 vs air), kmaw gun (100 dmg).
- **Laser Drone** (`cordrone`) — 400 hp; heat-ray weapon (range 650, 225 dmg).
- **Drone Carrier** (`cordronecarryair`) — 30000 metal, 70000 hp, speed 40. Spawns up to 10 Laser Drones (5 starting), engagement range 1300, control radius 1100, spawn rate 6.
- **Legion Rocket Siege Gunship** (`legmost3`) — 15000 metal, 18000 hp, speed 130. Heavy rocket (range 1050, 6-round burst, 500 dmg).
- **Apex Tyrannus** (`legfortt4`) — 100000 metal, 200000 hp, speed 30, radar 2200, cruise alt 180. Triple plasma (range 1400, 1600 dmg, 270 vs air, accuracy 350 / spray 600), semiauto (range 900, fast 0.1 reload, 72 vs air), AA missiles (range 1400, 300 vs air). Tagged `T4AIR` (unit and weapon target categories) so it can engage the opposing experimental flagships.

**T3 air labs and constructors:** the three T3 Aircraft Gantries (`armapt3` / `corapt3` / `legapt3`) are put back on every faction's T2 air, bot and vehicle constructors (`aca` / `ack` / `acv`; BAR itself no longer offers them, so without this the reworked aircraft are unreachable), and every T3 air factory gets all three T2 air constructors (`armaca` / `coraca` / `legaca`) in its build menu. Existing build options are preserved.

**Other:** the Armada T3 Aircraft Plant (`armapt3`) borrows the Cortex T3 lab's (`corapt3`) model (`Units/CORAPT3.s3o`), script (`Units/CORAPT3.cob`), and collision volumes so it renders correctly.

## 1.3.9
- Apex Flying Epoch: Ferret missiles range 1000 → **850**, vs-air damage 1000 → **500**; Tachyon Lance range 1100 → **800**, reload 2 → **2.5 s**, damage 2400 → **1800**; the Superheavy Tachyon Lance mount now only targets surface units (`onlytargetcategory = "SURFACE"`). Only functional changes vs 1.3.8 (file re-formatted).

## 1.3.8
- Apex Flying Epoch: Ferret missiles vs-air damage 2250 → **1000**; Superheavy Tachyon Lance range 1800 → **1500**, Tachyon Lance range 1350 → **1100**. Only functional changes vs 1.3.6 (Tyleno's numbering skips 1.3.7).

## 1.3.6
- Apex Flying Epoch: Superheavy Tachyon Lance range 2450 → **1800** (the Tachyon Lance stays 1350). Only functional change vs 1.3.5.

## 1.3.5
- Apex Flying Epoch: both plasma weapon definitions are converted into blue large beam lasers — **Superheavy Tachyon Lance** (range 2450, 7500 dmg, 4.5 s reload, 2500 E/shot) and **Tachyon Lance** (range 1350, 2400 dmg, 2 s reload, 600 E/shot); all five mounts are retained.
- Black Hydra: Death Star Superlaser damage 30000 → 24000; accuracy/spray zeroed, burst fixed to a single projectile, gravity and CEG tag cleared.
- Apex Tyrannus: can now target the opposing T4 experimental aircraft (`T4AIR` added to its category and to the plasma / semiauto / AA missile target categories); plasma gets accuracy 350 and spray 600, anti-air damage trimmed (plasma 450 → 270, semiauto 120 → 72).
- T3 air labs (`armapt3` / `corapt3` / `legapt3`) restored to the build menus of each faction's T2 air, bot and vehicle constructors (`aca` / `ack` / `acv`), and all three T2 air constructors (`armaca` / `coraca` / `legaca`) added to every T3 air factory (cross-faction). Both are idempotent: nothing is duplicated and existing build options stay. (Version number is Tyleno's; it follows 1.0 directly.)

## 1.0
- Released as v1.0 (renamed from v0.10; no functional changes — same file, just the version bump to 1.0). Songi joins Tyleno as co-developer.
- Fixed the Armada T3 Aircraft Plant (`armapt3`): it now uses the Cortex T3 air lab's model (`Units/CORAPT3.s3o`), script (`Units/CORAPT3.cob`), and collision volumes (copied from `corapt3`), so the Armada T3 air lab renders correctly instead of a broken/missing model — the "Songi" fix.
- Otherwise formatting only (aligned assignments + per-unit section headers); no balance changes vs 0.9.

## 0.9
- Removed the Hornet (`armblade`) rework — it's no longer touched by this tweak. No other balance changes; formatting only.

## 0.8
- Removed the three T3 Aircraft Gantries (`armapt3` / `corapt3` / `legapt3`) and the cross-faction con-plane build wiring — the tweak now only reworks aircraft, it no longer adds buildings.
- Grand Liche retuned: health 23000 → 19000, speed 200 → 180, nuclear missile range 1050 → 850.
- Laser Drone health 4000 → 400.

## 0.7
- Rebalanced Grand Liche costs: metal 18000 → 45000, energy 300000 → 700000.

## 0.6
- Initial release: three T3 Aircraft Gantries, cross-faction con-plane access, and the nine aircraft reworks (Hornet, Apex Flying Epoch, Grand Liche, Black Hydra, Epic Dragon, Laser Drone, Drone Carrier, Legion Rocket Siege Gunship, Apex Tyrannus).