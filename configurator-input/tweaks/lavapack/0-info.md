# Description
Hi, i'm Djarshi a player in the game Beyond all Reason.

Around 2024 I've started writing tweaks in Beyond All Reason since we've played alot of lava. I like the economy aspect of the game. I sometimes like tower defense games. But for this I liked the chokepoint.
Scaling up and hammering epic weapons to eachother. This led to a collection of tweaks that help support economy, slow down some early-game enders

After a while we did separate out some tweaks. This tweak is often used in conjunction with QoL which is made by ZopMaxima. As of v5.2 it also carries contributions from txpera, Tyleno, Songi, Inimitable_Wolf and oldmanyoung.

# Current effect
- Changes epic converter size to footprint of an AFUS.
- Adds Epic Metal extractor: **40 metal/s on any spot** (flat via `makesMetal`, only while on and while its 400 E/s upkeep is paid), built by the T2 constructors (ack/aca/acv). Placed on a T2 or T1 mex it acts as an upgrade (BAR's UI accepts it there and the Mex Upgrade Reclaimer removes the old mex and refunds it); on an empty spot it is a direct build.
- Eco multipliers are normalised to net 1.
- Adds Epic Geothermal powerplant (8x T2 geo output = 10 000 E, 120k storage) with an Asylum-class plasma deflector (radius 947). (Stargate Atlantis style)
- Adds Epic construction turret 3000BP, 2000 reclaim and 50% repair speed.
- Adds Legendary AFUS (MAX 1 per player)
- Adds Legendary Energy Converter `t3econv` (converts 30,000 energy into 750 metal/s, limit 5, cloaked/stealthed, no radar/sonar, built from all T2 cons)
- Adds Roomba (epic battlefield vacuum, 4000 BP, speed 290, built from T3 air plants)
- EMP silo stockpile limited to 5 (armemp / cortrem / legperdition)
- Behemoths x2.5 price, legion mech x1.5
- Pawn launcher & unit cannons are removed.
- Disables sea lab functions if LAVA
- T2 air of other races in experimental aircraft plant
- Epic Fusion Reactors (armafust3/corafust3/legafust3): x8 output, x7.2 cost, x6 buildtime of their T2 Advanced Fusion
- All transports are 33% slower
- Base builders reclaim at 2/3 and repair at 50% of their build power, and don't block pathing
- On lava maps commanders don't auto-heal

## 5.6
 - Epic Metal Extractor (`t3mmex`) is now **spot-independent**: 40 metal/s on a 2.15 spot and on a 4.3 spot alike (5.5 gave 39.4 / 48.0 because the T2's own extraction, 0.004 x spot, was added on top of the flat part; the earlier "2.3 spot" figures were a miscalculation, base spots are 2.15 and strong spots 4.3). The unit is a builder without build options, so the engine never extracts from it; `extractsmetal` and `stealth` stay in the def because BAR's UI reads them to accept it as an upgrade on a T2 mex. Build energy cost 47 385 → **33 170** (-30%), upkeep 300 → **400 E/s** (10 E per metal); metal cost (2 400) and placement are unchanged.
 - Base builders (`armrespawn` / `correspawn` / `legnanotcbase`) no longer block pathing (`blocking = false`): units can walk through them.

## 5.5
 - Epic Metal Extractor (`t3mmex`) reworked: **40 metal/s on a 2.3 spot** — 30.8 flat via `makesMetal` (only while turned on and while its **300 E/s** upkeep is paid) plus the T2's own extraction (0.004 × spot = 9.2 on a 2.3 spot, 18.4 on a 4.6 spot), so 40 on 2.3 spots and 49.2 on 4.6 spots (was 16× spot-dependent extraction, i.e. 36.8 / 73.6 m/s, for 500 E/s). `extractsmetal` must equal the T2's value (and the unit is `stealth`, like the Epic Fusion) because BAR's UI snap widget only accepts a mex-on-mex as an upgrade when the new one is at least as strong. Costs 2 400 metal / 47 385 energy (+25% / +95% vs the old 1 920 / 24 300). It is built by the T2 constructors (ack / aca / acv). Placed on a T2 mex it works as an **upgrade**: BAR's UI snap widget accepts it there (equal extraction strength + `stealth` = "special" extractor) and the Mex Upgrade Reclaimer removes the T2 and refunds its metal when the T3 finishes. An attempt to make the T2 mex the only builder was reverted — the engine turns builder units into `CBuilder`, which never extracts, so the T2 mexes stopped producing metal. Land / shallow water only (4×4, like the T2).
 - **Epic Geothermal Powerplant** (`armageot3` / `corageot3` / `legageot3`) rebalanced: output **12 500 → 10 000 E** (now 8x the T2 geo instead of 10x; it was exactly as metal-efficient as a T2 while building 3.8x faster per output), buildtime 88 000 → **95 000**; costs and storage unchanged. Its plasma deflector is now **Asylum-class** (`armgatet3` values: power 26 000, regen 208/s for 1 968 E/s, `intercepttype 999`) with a **947 radius** bubble (was a 6 700 / 69/s, radius 750, type-1 shield).
 - Legendary Energy Converter renamed `legendaryenergyconverter` → **`t3econv`**; radar, sonar and seismic removed (no sensors on it), and dead keys dropped (`ic`/`icradius` are read by nothing, `autorepair` is not a Recoil UnitDef key, `decloakonfire` is meaningless without weapons) plus a redundant `mergeInPlace` after the deep copy. Stats unchanged.
 - Also fixed: the Legion Epic Fusion tooltip is now actually set (`hasLegion` was an undefined global and always nil).
 - Eco multipliers normalised to net 1.

## 5.4
 - Epic Fusion Reactors (`armafust3` / `corafust3` / `legafust3`) rebalanced: output is x8 and costs x7.2 and build time is x6 (compared to T2 AFUS), instead of the 15% output reduction which made the build time quite high compared to cost.

## 5.3
 - Epic Fusion Reactors (`armafust3` / `corafust3` / `legafust3`, the T3 fusions — not the T2 Advanced Fusion Reactors): energy output reduced by 15% (applied after the mulAfus scaling; tooltips update automatically since they read `energymake`).
 - All transports (`transportcapacity > 0`, air and sea) have their speed reduced by 33% (`speed * 0.67`).
 - Base builders (`armrespawn` / `correspawn` / `legnanotcbase`) now reclaim at 2/3 of their build power (`reclaimspeed = workertime * 2/3`, like the epic construction turret) and repair at 50% (`repairspeed = workertime * 0.5`). Their `workertime` comes from the `commanderbuildersbuildpower` modoption. The Epic Construction Turrets (`armnanotct3` / `cornanotct3` / `legnanotct3`) also repair at 50% of their build power (1500 at 3000 BP).
 - On lava maps (`map_waterislava`) all commanders — every unit tagged `customparams.iscommander`, base and evolution levels — lose their passive auto-heal (`autoheal` / `idleautoheal` set to 0; the base value is 5 hp/s), so lava damage sticks.

## 5.2
 - New unit: Legendary Energy Converter (`legendaryenergyconverter`, cloned from `legadveconv`) — converts 30,000 energy into 750 metal/s, limit 5, cloaked + stealthed (sonar stealth too), 10k hp, radar 2500, built from all three factions' T2 cons (aca/ack/acv) via `addC`.
 - New unit: Roomba (`armfify_t3resbot`, cloned from `armfify`) — epic battlefield vacuum, 4000 BP, speed 290, 250 hp, vtol armor, built from the T3 air plants (`armapt3` / `corapt3` / `legapt3`).
 - EMP stockpile limit: `armemp`, `cortrem` and `legperdition` now capped at `stockpilelimit = "5"`.
 - Contributions from: txpera, Tyleno, Songi, Inimitable_Wolf, oldmanyoung.
 - Note: the build-option calls for the new units use `addC(builder, unit)` directly (matching the per-builder signature) rather than `addU2BO`.

## 5.1
 - New: setDesc helper — writes i18n_<lang>_humanname/_tooltip across en/fr/de/es.
 - New: Epic Fusion Reactors (armafust3/corafust3/legafust3, in-game "Epic Fusion Reactor") are now scaled from their T2 Advanced Fusion via mulAfus:
     - hp x1.5, energymake x10, buildtime = T2 x 10 x 0.75, cost x8, custom explosion.
     - Arm T3 fusion gets energystorage x 1.5 and stealth = true (faction flavor).
     - All three get localized tooltips showing their energy output.
 - Safer access — previously unconditional lines that would crash if a unitdef was nil are now guarded:
     - armbotrail disable → if uDefs["armbotrail"] then
     - armvulc / corbuzz x10 → each wrapped in if uDefs[...] then
 - Shipyards are now only disabled on lava maps — the armsy/armasy/etc. zeroing block moved inside if noSea then. On normal maps shipyards survive.
 - Removed the corjugg x2.5 and legeheatraymech / legeheatraymech_old x1.5 cost tweaks (gone entirely).
 - cheapermake neutralized — multiplier changed from 0.9 to 1 (no actual discount anymore; the loop is kept but is a no-op) and made nil-safe (energymake or 0).
 - Adds a mulConv function for shrinking converter footprints (collision volumes, yardmap, feature dead/heap), but it's defined and never called — dead code in this version; the old table.merge footprint-6 fix is still what runs.

## 4.15
 - Refactor: renames addUnitToBO → addU2BO, consistently uses the uDefs alias.
 - Adds helpers: round10, allBOs (every unit with buildoptions), rmvBOArr/rmvID — the tweak can now remove buildoptions, not just add them.
 - Epic Construction Turret gets reclaimspeed = 2000 (new — faster reclaim).
 - New: cheapermake — every unit that produces energy gets -10% metal/energy cost (* 0.9).
 - New: lava/no-sea handling (if noSea then, where noSea = mods.map_waterislava):
     - Syncs armuwgeo minwaterdepth from coruwgeo.
     - Sets maxwaterdepth on all metal extractors / geothermals.
     - On hover-tide maps: strips buildoptions from eco units, forces waterline=0/minwaterdepth=1 on the rest, tags enabled_on_no_sea_maps.
     - Disables submerge + zeroes maxwaterdepth for cruise-altitude (air) units.
 - Keeps the v4.13 cost multipliers (corjugg x2.5, heatray mechs x1.5, Berthas x10) and the unconditional shipyard/botrail disable.

## 4.13
 - Defines the four new T3 units (nanotct3, ageot3, afuslegendary, t3mmex) and wires them into all three factions' T2 cons.
 - Legendary Fusion (afuslegendary) is scaled off the normal armafus (x30 cost, x50 energy, x10 hp, maxthisunit=1).
 - Cost tweaks: corjugg x2.5, legeheatraymech / legeheatraymech_old x1.5, Bertha/Vulcan/Starfall (armvulc/corbuzz/legstarfall) x10.
 - Disables armbotrail (health=0) and all shipyards (armsy, armasy, corsy, corasy, legsy, legasy) unconditionally.
 - Converter size fix for armmmkrt3/cormmkrt3/legadveconvt3 (footprint 6x6).