-- LavaPack (Djarshi) v5.6
-- Contributions from: txpera, Tyleno, Songi, Inimitable_Wolf, oldmanyoung
local mods = Spring.GetModOptions()
local noSea = mods.map_waterislava
local uDefs = UnitDefs or {}
local races = {"arm", "cor", "leg"}
local cps = 'customparams'
local bos = 'buildoptions'
local mc = 'metalcost'
local ec = 'energycost'
local em = 'energymake'
local est = 'energystorage'
local wt = 'workertime'
local allBOs = {}

for id, def in pairs(uDefs) do
	if def and def[bos] then
		table.insert(allBOs, id)
	end
end
local function setDesc(def, name, tip)
	local latin = {'en','fr','de','es'}
	if def then
		for i = 1, #latin do
			if name then
				def[cps]['i18n_'..latin[i]..'_humanname'] = name
			end
			if tip then
				def[cps]['i18n_'..latin[i]..'_tooltip'] = tip
			end
		end
	end
end
local function addC(conName, newUnit)
    if
        uDefs[conName] and uDefs[conName][bos] and
            not table.contains(uDefs[conName][bos], newUnit)
     then
        table.insert(uDefs[conName][bos], newUnit)
    end
end
local function addU2BO(newUnit, ...)
    local rest = {...}
    for i, v in ipairs(rest) do
        addC(v, newUnit)
    end
end
-- add a unit to the buildoptions of every faction's T2 constructors (ack/aca/acv)
local function addU2BOAll(newUnit)
    for _, m in ipairs(races) do
        addU2BO(newUnit, m .. "ack", m .. "aca", m .. "acv")
    end
end
local function clone(u, newU, obj)
    if uDefs[u] and not uDefs[newU] then
        uDefs[newU] = table.merge(uDefs[u], obj)
    end
    return uDefs[newU]
end
local function rmvBO(conID, id)
	local cDef = UnitDefs[conID]
	local uDef = UnitDefs[id]
	if cDef and uDef then
		for k, v in pairs(cDef[bos]) do
			if v == id then
				table.remove(cDef[bos], k)
				break
			end
		end
	end
end
local function rmvBOArr(conIDs, id)
	for i = 1, #conIDs do
		rmvBO(conIDs[i], id)
	end
end
local function rmvID(id)
	rmvBOArr(allBOs, id)
end
local ym =
    "h cbbybjyybc bjbjjbbjjb yjbjbjjbbb ybjjjbjjjy jbjbjjjbjb bjbjjjbjbj yjjjbjjjby bbbjjbjbjy bjjbbjjbjb cbyyjbybbc"
uDefs["armageo"].yardmap = ym
uDefs["corageo"].yardmap = ym
uDefs["armuwageo"].yardmap = ym
uDefs["coruwageo"].yardmap = ym
if (uDefs["legageo"]) then
    uDefs["legageo"].yardmap = ym
end
for l, m in pairs({"arm", "cor", "leg"}) do
    local n, o, p = m == "arm", m == "cor", m == "leg"
    clone(
        m .. "nanotct2",
        m .. "nanotct3",
        {
            icontype = "armrespawn",
            metalcost = 3360,
            energycost = 51200,
            builddistance = 625,
            buildtime = 88000,
            collisionvolumescales = "61 128 61",
            footprintx = 6,
            footprintz = 6,
            health = 8800,
            mass = 37200,
            sightdistance = 625,
            workertime = 3000,
            reclaimspeed = 2000,
            canrepeat = true,
            objectname = p and "Units/legnanotcbase.s3o" or o and "Units/CORRESPAWN.s3o" or "Units/ARMRESPAWN.s3o",
            customparams = {
                i18n_en_humanname = "Epic Construction Turret",
                i18n_en_tooltip = "Even more build power!"
            }
        }
    )
    clone(
        m .. "ageo",
        m .. "ageot3",
        {
            icontype = "armageo",
            buildtime = 95000,
            collisionvolumeoffsets = "0 0 0",
            collisionvolumescales = "61 128 61",
            energycost = 270000,
            energymake = 10000,
            energystorage = 120000,
            footprintx = 7,
            footprintz = 7,
            health = 7120,
            idleautoheal = 33,
            idletime = 1800,
            maxacc = 0,
            maxdec = 0,
            maxslope = 15,
            maxwaterdepth = 5,
            metalcost = 16000,
            objectname = "Units/mission_command_tower.s3o",
            buildpic = "scavengers/mission_command_tower.dds",
            script = "mission_command_tower.cob",
            seismicsignature = 0,
            selfdestructas = "advgeo",
            -- extended from 'ym' of other geo's
            yardmap = "h oooooooooooooo oooooooooooooo oocbgybsyybcoo oobsbssbbssboo ooysbsbssbbgoo ooybsssbsssyoo oosbsbsssbsboo oobsbsssbsbsoo ooysssbsssbyoo oogbbssbsbsyoo oobssbbssbsboo oocbyysbygbcoo oooooooooooooo oooooooooooooo",
            sightdistance = 345,
            customparams = {
                i18n_en_humanname = "Epic Geothermal Powerplant",
                i18n_en_tooltip = "Produces 8x T2 Geothermal (10 000 E) + Asylum-class plasma deflector (radius 947). (tweaked by Djarshi & txpera)",
                shield_color_mult = 0.99,
                shield_power = 13000,
                shield_radius = 947
            },
            weapondefs = {
                repulsor = {
                    avoidfeature = false,
                    craterareaofeffect = 0,
                    craterboost = 0,
                    cratermult = 0,
                    edgeeffectiveness = 0.15,
                    name = "PlasmaRepulsor",
                    soundhitwet = "sizzle",
                    weapontype = "Shield",
                    shield = {
                        alpha = 0.17,
                        armortype = "shields",
                        energyupkeep = 0,
                        force = 2.5,
                        intercepttype = 999,
                        power = 26000,
                        powerregen = 208,
                        powerregenenergy = 1968,
                        radius = 947,
                        repulser = true,
                        smart = true,
                        startingpower = 8125,
                        visiblerepulse = true,
                        badcolor = {
                            [1] = 1,
                            [2] = 0.2,
                            [3] = 0.2,
                            [4] = 0.2
                        },
                        goodcolor = {
                            [1] = 0.2,
                            [2] = 1,
                            [3] = 0.2,
                            [4] = 0.17
                        }
                    }
                }
            },
            weapons = {
                [1] = {
                    def = "REPULSOR",
                    onlytargetcategory = "NOTSUB"
                }
            }
        }
    )
    for l, q in pairs({m .. "nanotc", m .. "nanotct2"}) do
        if uDefs[q] then
            uDefs[q].canrepeat = true
        end
    end
    local AFU = m .. "afust3"
    if uDefs[AFU] then
        uDefs[AFU].explodeas = "customfusionexplo"
        uDefs[AFU].selfdestructas = "advancedFusionExplosionSelfd"
    end
end
local nfa =
    clone(
    "lootboxplatinum",
    "afuslegendary",
    {
        icontype = "lootboxplatinum",
        buildpic = "other/resourcecheat.dds",
        buildtime = 120000,
        metalmake = 0,
        footprintx = 4,
        footprintz = 4,
        yardmap = "yooy oooo oooo yooy",
        explodeas = "ScavComBossExplo",
        reclaimable = true,
        customparams = {
            i18n_en_humanname = "Legendary Fusion Reactor",
            i18n_en_tooltip = "Makes 50x of AFUS, Transportable, Unique (Very Hazardous)",
            shield_color_mult = 0.99,
            shield_power = 56000,
            shield_radius = 1250,
            fall_damage_multiplier = 15
        },
        weapondefs = {
            repulsor = {
                avoidfeature = false,
                craterareaofeffect = 0,
                craterboost = 0,
                cratermult = 0,
                edgeeffectiveness = 0.15,
                name = "PlasmaRepulsor",
                soundhitwet = "sizzle",
                weapontype = "Shield",
                shield = {
                    alpha = 0.25,
                    armortype = "shields",
                    energyupkeep = 0,
                    force = 2.5,
                    intercepttype = 1,
                    power = 56000,
                    powerregen = 1300,
                    powerregenenergy = 100000,
                    radius = 1250,
                    repulser = true,
                    smart = true,
                    startingpower = 1,
                    visiblerepulse = true,
                    badcolor = {
                        [1] = 1,
                        [2] = 0.1,
                        [3] = 0.1,
                        [4] = 0.1
                    },
                    goodcolor = {
                        [1] = 0.1,
                        [2] = 1,
                        [3] = 0.1,
                        [4] = 0.1
                    }
                }
            }
        },
        weapons = {
            [1] = {
                def = "REPULSOR",
                onlytargetcategory = "NOTSUB"
            }
        }
    }
)
local naf = uDefs["armafus"]
if (naf) then
    nfa[mc] = naf[mc] * 30
    nfa[ec] = naf[ec] * 30
    nfa[em] = naf[em] * 50
    nfa[est] = naf[est] * 50
    nfa.health = naf.health * 10
    nfa.maxthisunit = 1
end

local function mulAfus(t2, t3, hpMul, scale, costScale)
	if t2 and t3 then
		t3.health = t2.health * hpMul
		t3.buildtime = t2.buildtime * scale * 0.75
		t3[mc] = t2[mc] * costScale
		t3[ec] = t2[ec] * costScale
		t3[em] = t2[em] * scale
		t3.explodeas = 'advancedFusionExplosionSelfd'
	end
end


do
    --Afus faction attributes.
    local hpMul = 1.5
    local scale = 8
    local costScale = 8 * 0.9
    local af3 = uDefs['armafust3']
    local cf3 = uDefs['corafust3']
    local lf3 = uDefs['legafust3']
    mulAfus(uDefs['armafus'], af3, hpMul, scale, costScale)
    mulAfus(uDefs['corafus'], cf3, hpMul, scale, costScale)
    mulAfus(uDefs['legafus'], lf3, hpMul, scale, costScale)
    --Arm
    af3[est] = af3[est] * hpMul
    af3.stealth = true
    --Leg
    if lf3 then
        setDesc(lf3, nil, 'Produces ' .. lf3[em] .. ' Energy (Hazardous)')
    end
    for _, t3 in ipairs({af3, cf3}) do
        setDesc(t3, nil, 'Produces ' .. t3[em] .. ' Energy (Hazardous)')
    end
end

addU2BOAll("afuslegendary")
local newT3Mex =
    clone(
    "armmoho",
    "t3mmex",
    {
        icontype = "armmoho",
        health = 6200,
        metalstorage = 2000,
        buildpic = "scavengers/scavsafeareabeacon.DDS",
        buildtime = 30000,
        reclaimable = true,
        objectname = "scavs/scavsafeareabeacon.s3o",
        script = "Units/ARMEYES.cob",
        energycost = 33170,
        metalcost = 2400,
        energyupkeep = 400,
        explodeas = "geo",
        -- v5.6: spot-independent 40 metal/s, flat via makesMetal (only while turned on and
        -- while the upkeep is paid). The unit is a builder without build options, so the
        -- engine makes it a CBuilder and it never extracts: a 4.3 spot yields exactly as
        -- much as a 2.15 spot. extractsmetal stays at the T2's value (and the unit is
        -- stealth) because BAR's UI snap widget reads those from the def to accept it as
        -- an upgrade on top of a T2 mex; the Mex Upgrade Reclaimer removes the T2 and
        -- refunds it once the T3 finishes.
        makesmetal = 40,
        extractsmetal = 0.004,
        stealth = true,
        builder = true,
        workertime = 1,
        builddistance = 1,
        buildoptions = {},
        onoffable = true,
        activatewhenbuilt = true,
        footprintx = 4,
        footprintz = 4,
        maxslope = 30,
        maxwaterdepth = 20,
        yardmap = "h oooooooo osssssso osssssso ossoosso ossoosso osssssso osssssso oooooooo",
        customparams = {
            i18n_en_humanname = "Epic Metal Extractor",
            i18n_en_tooltip = "Produces 40 Metal/s (any spot) / Storage (upkeep 400 energy/s)",
            unitgroup = "metal",
            techlevel = 3
        }
    }
)

-- The Epic mex is placed by the T2 constructors like any other mex. BAR's UI snap widget
-- accepts it on top of a T2 mex (equal extraction strength + stealth = "special" upgrade)
-- and the Mex Upgrade Reclaimer removes the T2 and refunds it once the T3 finishes.
addU2BOAll("t3mmex")

if ( uDefs["armbotrail"] ) then
  uDefs["armbotrail"].health = 0
  uDefs["armbotrail"].maxthisunit = 0
end

for _, m in ipairs(races) do
    for _, t3 in ipairs({"nanotct3", "ageot3"}) do
        addU2BO(m .. t3, m .. "ack", m .. "aca", m .. "acv") -- faction-specific: own race only
    end
end

-- cross faction conplane builds.
for _, m in ipairs(races) do
    local others = {}
    for _, o in ipairs(races) do
        if o ~= m then others[#others + 1] = o .. "apt3" end
    end
    addU2BO(m .. "aca", others[1], others[2])
end

for _, id in ipairs({"armvulc", "corbuzz", "legstarfall"}) do
    local d = uDefs[id]
    if d then d[mc] = d[mc] * 10 end
end
if noSea then
    for _, unit in ipairs({"armsy","armasy","corsy","corasy", "legsy","legasy"}) do
        if ( uDefs[unit] ) then
            uDefs[unit].health = 0
            uDefs[unit].maxthisunit = 0
        end
    end
end
-- v5.3: on lava maps commanders lose their auto-heal, so lava damage sticks.
if noSea then
    for _, uDef in pairs(uDefs) do
        if uDef[cps] and uDef[cps].iscommander then
            uDef.autoheal = 0
            uDef.idleautoheal = 0
        end
    end
end
-- converter size fix
for l, m in pairs({"armmmkrt3", "cormmkrt3", "legadveconvt3"}) do
    if (uDefs[m]) then
        uDefs[m] = table.merge(uDefs[m], {footprintx = 6, footprintz = 6})
    end
end
-- cheapermake
for name, unitDef in pairs(uDefs) do
  if ( (unitDef[em] or 0) > 0 ) then
     unitDef[mc] = (unitDef[mc] or 0) * 1
     unitDef[ec] = (unitDef[ec] or 0) * 1
  end
end


local newID = "t3econv" -- formerly legendaryenergyconverter
local def = table.copy(uDefs["legadveconv"] or {})
uDefs[newID] = def
local afus = uDefs["legafus"] or uDefs["corafus"] or uDefs["armafus"]
if afus then
    def.footprintx = afus.footprintx
    def.footprintz = afus.footprintz
    def.yardmap = afus.yardmap
end
def.objectname = "Units/LEGRAMPART.s3o"
def.script = "Units/legrampart.cob"
def.buildpic = "legrampart.DDS"
def.icontype = "legadveconvt3"
def[mc] = 51200
def[ec] = 1248000
def.buildtime = 300000
def.health = 10000
def.mass = 75000
def.metalstorage = 17500
def.sightdistance = 1250
def.customparams.energyconv_capacity = 30000
def.customparams.energyconv_efficiency = 0.025
def.sonarstealth = true
def.stealth = true
def.cancloak = true
def.cloakcost = 7500
def.mincloakdistance = 50
def.unitrestricted = 5
def.autoheal = 50
def.idletime = 0
def.idleautoheal = 50
setDesc(def, "Legendary Energy Converter", "Converts 30,000 energy into 750 metal per second - Limit 5")
addU2BOAll(newID)

--- EMP max 5
for _, unitName in ipairs({
    "armemp",
    "cortrem",
    "legperdition",
}) do
    local ud = uDefs[unitName]

    if ud and ud.weapondefs then
        for _, wd in pairs(ud.weapondefs) do
            wd.customparams = wd.customparams or {}
            wd.customparams.stockpilelimit = "5"
        end
    end
end

-- roomba
local rid = "armfify_t3resbot"
local rsrc = uDefs["armfify"]

if rsrc then
    local roomba = table.copy(rsrc)

    uDefs[rid] = roomba

    setDesc(
        roomba,
        "Roomba",
        "Epic Battlefield Vacuum"
    )

    -- Use the stock ARM Firefly strategic/minimap icon.
    roomba.icontype = "armfify"

    roomba[mc] = 1200
    roomba[ec] = 25000
    roomba.buildtime = 45000
    roomba.speed = 290
    roomba.health = 250
    roomba[wt] = 4000

    roomba.customparams = roomba.customparams or {}
    roomba.customparams.armordef = "vtol"

    for _, m in ipairs(races) do
        addC(m .. "apt3", rid)
    end
end

-- v5.3: all transports are 33% slower.
for _, uDef in pairs(uDefs) do
    if (uDef.transportcapacity or 0) > 0 then
        uDef.speed = uDef.speed * 0.67
    end
end

-- v5.3: base builders (armrespawn / correspawn / legnanotcbase) reclaim at
-- 2/3 of their build power (like the epic turret) and repair at only 50%.
-- v5.6: they no longer block pathing (units can walk through them).
for _, id in ipairs({"armrespawn", "correspawn", "legnanotcbase"}) do
    local bb = uDefs[id]
    if bb then
        bb.reclaimspeed = (bb[wt] or 0) * 2 / 3
        bb.repairspeed = (bb[wt] or 0) * 0.5
        bb.blocking = false
    end
end

-- v5.3: epic construction turrets also repair at 50% of their build power.
for _, id in ipairs({"armnanotct3", "cornanotct3", "legnanotct3"}) do
    local t3 = uDefs[id]
    if t3 then
        t3.repairspeed = (t3[wt] or 0) * 0.5
    end
end

-- v5.5: eco multipliers neutralised. Whatever the host sets for energy production, metal
-- extraction or energy conversion (each combined with the generic resource-income
-- multiplier), the net result is 1: every field BAR scales afterwards in alldefs_post.lua
-- is pre-scaled by 1/x here. Not touched: buildpower / build-distance multipliers and
-- the AI (scavenger / raptor) income scaling.
do
    local function opt(k) return tonumber(mods[k]) or 1 end
    local ri = opt("multiplier_resourceincome")
    local xE = opt("multiplier_energyproduction") * ri
    local xM = opt("multiplier_metalextraction") * ri
    local xC = opt("multiplier_energyconversion") * ri
    if xE ~= 1 or xM ~= 1 or xC ~= 1 then
        local inv, inm, inc = 1 / xE, 1 / xM, 1 / xC
        for _, uDef in pairs(uDefs) do
            local cp = uDef[cps] or {}
            if xE ~= 1 then
                if uDef[em] then
                    uDef[em] = uDef[em] * inv
                    if uDef[est] then uDef[est] = uDef[est] * inv end
                end
                if uDef.windgenerator and uDef.windgenerator > 0 then
                    uDef.windgenerator = uDef.windgenerator * inv
                    -- BAR does (energymultiplier or 1) * x: pre-set it so it ends at 1
                    cp.energymultiplier = (tonumber(cp.energymultiplier) or 1) * inv
                    if uDef[est] then uDef[est] = uDef[est] * inv end
                end
                if uDef.tidalgenerator then
                    uDef.tidalgenerator = uDef.tidalgenerator * inv
                    if uDef[est] then uDef[est] = uDef[est] * inv end
                end
                if uDef.energyupkeep and uDef.energyupkeep < 0 then
                    uDef.energyupkeep = uDef.energyupkeep * inv
                    if uDef[est] then uDef[est] = uDef[est] * inv end
                end
            end
            if xM ~= 1 and uDef.extractsmetal and uDef.extractsmetal > 0 then
                local me = tonumber(cp.metal_extractor) or 0
                if me > 0 then -- BAR only scales mexes tagged with metal_extractor
                    uDef.extractsmetal = uDef.extractsmetal * inm
                    cp.metal_extractor = me * inm
                    if uDef.metalstorage then uDef.metalstorage = uDef.metalstorage * inm end
                end
            end
            -- energy conversion (metal makers / converters)
            if xC ~= 1 and cp.energyconv_capacity and cp.energyconv_efficiency then
                cp.energyconv_efficiency = tonumber(cp.energyconv_efficiency) * inc
                if uDef.metalstorage then uDef.metalstorage = uDef.metalstorage * inc end
                if uDef[est] then uDef[est] = uDef[est] * inc end
            end
            uDef[cps] = cp
        end
    end
end
