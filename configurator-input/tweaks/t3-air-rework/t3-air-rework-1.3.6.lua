-- T3 Air Rework v1.3.6 (Tyleno)
-- Fixed T3 Arm Air Lab (Songi) + various experimental air unit buffs (Tyleno)

local U = UnitDefs

-- Armada T3 Aircraft Plant → use Cortex model + script
do
	local u = U.armapt3
	local source = U.corapt3

	if u and source then
		u.objectname = source.objectname or "Units/CORAPT3.s3o"
		u.script     = source.script     or "Units/CORAPT3.cob"

		if source.collisionvolumeoffsets then
			u.collisionvolumeoffsets = source.collisionvolumeoffsets
		end
		if source.collisionvolumescales then
			u.collisionvolumescales = source.collisionvolumescales
		end
		if source.collisionvolumetype then
			u.collisionvolumetype = source.collisionvolumetype
		end
	end
end

-- Apex Flying Epoch
do
	local u = U.armfepocht4
	if u then
		u.name           = "Apex Flying Epoch"
		u.metalcost      = 125000
		u.energycost     = 2500000
		u.buildtime      = 1000000
		u.health         = 150000
		u.speed          = 36
		u.radardistance  = 2700
		u.cruisealtitude = 180

		local w = u.weapondefs or {}

		local x = w.ferret_missile
		if x then
			x.range      = 1000
			x.reloadtime = 1.4
			x.damage     = x.damage or {}
			x.damage.vtol = 2250
		end

		x = w.flak
		if x then
			x.range      = 850
			x.reloadtime = 0.53333
			x.damage     = x.damage or {}
			x.damage.vtol = 250
		end

		-- Convert both existing surface weapon definitions; all five mounts are retained.
		local function tachyon(x,n,r,rl,d,air,cmd,e,bt,thick,flare)
			if not x then return end
			local p={
				name=n,weapontype="BeamLaser",largebeamlaser=true,beamtime=bt,beamttl=2,
				corethickness=0.35,thickness=thick,texture3="largebeam",tilelength=120,
				scrollspeed=4,beamdecay=0.05,laserflaresize=flare,
				rgbcolor="0.1 0.85 1",rgbcolor2="1 1 1",
				range=r,reloadtime=rl,weaponvelocity=1500,tolerance=10000,
				areaofeffect=24,accuracy=0,sprayangle=0,burst=1,burstrate=0,
				projectiles=1,beamburst=false,minintensity=1,energypershot=e,
				explosiongenerator="custom:laserhit-large-blue",soundstart="annigun1",
				soundtrigger=true,noselfdamage=true,impactonly=true,impulsefactor=0,
				craterareaofeffect=0,craterboost=0,cratermult=0,camerashake=0,turret=true
			}
			for k,v in pairs(p) do x[k]=v end
			x.gravityaffected=nil; x.cegtag=nil
			x.damage=x.damage or {}
			x.damage.default=d; x.damage.vtol=air; x.damage.commanders=cmd
		end
		tachyon(w.heavyplasma,"Superheavy Tachyon Lance",1800,4.5,7500,750,1500,2500,0.8,14,14)
		tachyon(w.mediumplasma,"Tachyon Lance",1350,2,2400,350,600,600,0.35,6,8)
	end
end

-- Grand Liche
do
	local u = U.armlichet4
	if u then
		u.name        = "Grand Liche"
		u.description = "Triple Salvo Nuclear Missile Carrier"
		u.metalcost   = 45000
		u.energycost  = 700000
		u.health      = 19000
		u.speed       = 180

		u.customparams = u.customparams or {}
		u.customparams.i18n_en_humanname = "Grand Liche"
		u.customparams.i18n_en_tooltip   = "Front Line Obliterator"

		local w = u.weapondefs and u.weapondefs.nuclear_missile
		if w then
			w.weapontype         = "MissileLauncher"
			w.range              = 850
			w.burst              = 3
			w.burstrate          = 0.25
			w.reloadtime         = 15
			w.areaofeffect       = 800
			w.craterareaofeffect = 800
			w.tracks             = true
			w.turnrate           = 12000
			w.flighttime         = 8
			w.startvelocity      = 400
			w.weaponacceleration = 300
			w.weaponvelocity     = 1200
			w.weapontimer        = 8
			w.tolerance          = 12000
			w.burnblow           = true
			w.collideenemy       = true
			w.collidefeature     = true
			w.collidefriendly    = false
			w.avoidfriendly      = false
			w.avoidfeature       = false
			w.noselfdamage       = true

			w.damage = w.damage or {}
			w.damage.default    = 15000
			w.damage.commanders = 3500
			w.damage.vtol       = 2500
		end

		u.weapons = {
			{badtargetcategory = "VTOL", def = "NUCLEAR_MISSILE", onlytargetcategory = "SURFACE"}
		}
	end
end

-- Black Hydra
do
	local u = U.corfblackhyt4
	if u then
		u.name           = "Black Hydra"
		u.description    = "Apex Midrange Aerial Battle Fortress"
		u.metalcost      = 145000
		u.energycost     = 1000000
		u.buildtime      = 1000000
		u.health         = 170000
		u.speed          = 42
		u.cruisealtitude = 180

		u.customparams = u.customparams or {}
		u.customparams.i18n_en_humanname = "Black Hydra"
		u.customparams.i18n_en_tooltip   = "Apex aerial battle fortress armed with a devastating midrange superlaser."

		if u.weapondefs then
			for _, _w in pairs(u.weapondefs) do
				_w.camerashake = 0
			end
		end

		local w = u.weapondefs or {}

		local x = w.heavyplasma
		if x then
			x.name               = "Death Star Superlaser"
			x.weapontype         = "BeamLaser"
			x.accuracy           = 0
			x.movingaccuracy     = 0
			x.sprayangle         = 0
			x.burst              = 1
			x.burstrate          = 0
			x.projectiles        = 1
			x.beamburst          = false
			x.minintensity       = 1
			x.gravityaffected    = nil
			x.cegtag             = nil
			x.largebeamlaser     = true
			x.beamtime           = 1.5
			x.beamttl            = 2
			x.corethickness      = 0.65
			x.thickness          = 30
			x.texture3           = "largebeam"
			x.tilelength         = 120
			x.scrollspeed        = 4
			x.beamdecay          = 0.05
			x.laserflaresize     = 14
			x.rgbcolor           = "0.1 1.0 0.2"
			x.rgbcolor2          = "0.6 1.0 0.5"
			x.range              = 1400
			x.reloadtime         = 6
			x.weaponvelocity     = 1200
			x.tolerance          = 10000
			x.areaofeffect       = 64
			x.craterareaofeffect = 0
			x.craterboost        = 0
			x.cratermult         = 0
			x.explosiongenerator = ""
			x.cylindertargeting  = 1
			x.edgeeffectiveness  = 0.15
			x.energypershot      = 0
			x.firestarter        = 100
			x.impactonly         = 1
			x.impulsefactor      = 0
			x.noselfdamage       = true
			x.turret             = true

			x.damage = x.damage or {}
			x.damage.commanders = 3000
			x.damage.default    = 24000
			x.damage.subs       = 3000
			x.damage.vtol       = 1500
		end

		x = w.heavylaser
		if x then
			x.reloadtime = 0.75
			x.damage = x.damage or {}
			x.damage.default = 1500
			x.damage.vtol    = 150
		end

		x = w.ferret_missile
		if x then
			x.reloadtime = 1
			x.damage = x.damage or {}
			x.damage.vtol = 750
		end
	end
end

-- Epic Dragon
do
	local u = U.corcrwt4
	if u then
		u.name       = "Epic Dragon"
		u.metalcost  = 75000
		u.energycost = 450000
		u.buildtime  = 450000
		u.health     = 65000
		u.speed      = 105

		local w = u.weapondefs or {}

		local x = w.kmaw
		if x then
			x.range        = 500
			x.burst        = 12
			x.burstrate    = 0.03333
			x.reloadtime   = 0.4
			x.areaofeffect = 128
			x.damage       = x.damage or {}
			x.damage.default = 100
			x.damage.subs    = 25
		end

		x = w.edragon_missile
		if x then
			x.range      = 840
			x.reloadtime = 0.4
			x.damage     = x.damage or {}
			x.damage.bombers  = 225
			x.damage.fighters = 225
			x.damage.vtol     = 225
		end

		x = w.krowbosslaser
		if x then
			x.range      = 500
			x.reloadtime = 1.5
			x.damage     = x.damage or {}
			x.damage.default = 1500
		end

		x = w.krowbosslaser2
		if x then
			x.range      = 500
			x.reloadtime = 2.5
			x.damage     = x.damage or {}
			x.damage.default = 2500
		end
	end
end

-- Laser Drone
do
	local d = U.cordrone
	if d then
		d.name   = "Laser Drone"
		d.health = 400

		local w = d.weapondefs and d.weapondefs.heat_ray
		if w then
			w.range      = 650
			w.reloadtime = 0.9
			w.damage     = w.damage or {}
			w.damage.default = 225
			w.damage.vtol    = 25
		end
	end
end

-- Drone Carrier
do
	local u = U.cordronecarryair
	if u then
		u.name       = "Drone Carrier"
		u.metalcost  = 30000
		u.energycost = 500000
		u.buildtime  = 300000
		u.health     = 70000
		u.speed      = 40

		local w = u.weapondefs and u.weapondefs.plasma
		if w then
			w.customparams = w.customparams or {}
			local c = w.customparams
			c.carried_unit       = "cordrone"
			c.engagementrange    = "1300"
			c.spawnrate          = "6"
			c.maxunits           = "10"
			c.startingdronecount = "5"
			c.controlradius      = "1100"
		end
	end
end

-- Legion Rocket Siege Gunship
do
	local u = U.legmost3
	if u then
		u.name       = "Legion Rocket Siege Gunship"
		u.metalcost  = 15000
		u.energycost = 180000
		u.buildtime  = 150000
		u.health     = 18000
		u.speed      = 130

		local w = u.weapondefs and u.weapondefs.exp_heavyrocket
		if w then
			w.range          = 1050
			w.reloadtime     = 5
			w.burst          = 6
			w.burstrate      = 0.2
			w.areaofeffect   = 128
			w.weaponvelocity = 800
			w.damage         = w.damage or {}
			w.damage.default = 500
		end
	end
end

-- Apex Tyrannus
do
	local u = U.legfortt4
	if u then
		u.name           = "Apex Tyrannus"
		u.metalcost      = 100000
		u.energycost     = 2500000
		u.buildtime      = 1000000
		u.health         = 200000
		u.speed          = 30
		u.radardistance  = 2200
		u.sightdistance  = 1400
		u.cruisealtitude = 180

		-- Permit both opposing experimental flagships and existing VTOL counters.
		local function addT4Air(categories)
			categories=categories or ""
			for token in categories:gmatch("%S+") do
				if token:upper()=="T4AIR" then return categories end
			end
			return categories=="" and "T4AIR" or categories.." T4AIR"
		end
		u.category=addT4Air(u.category)
		for _,slot in pairs(u.weapons or {}) do
			local def=(slot.def or ""):lower()
			if def=="plasma" or def=="semiauto" then
				slot.onlytargetcategory=addT4Air(slot.onlytargetcategory or "SURFACE")
			elseif def=="aa_missiles" then
				slot.onlytargetcategory=addT4Air(slot.onlytargetcategory or "VTOL")
			end
		end

		local w = u.weapondefs or {}

		local x = w.plasma
		if x then
			x.range          = 1400
			x.reloadtime     = 2
			x.projectiles    = 3
			x.accuracy       = 350
			x.sprayangle     = 600
			x.weaponvelocity = 850
			x.areaofeffect   = 160
			x.damage         = x.damage or {}
			x.damage.default = 1600
			x.damage.vtol    = 270
		end

		x = w.semiauto
		if x then
			x.range      = 900
			x.reloadtime = 0.1
			x.damage     = x.damage or {}
			x.damage.default = 80
			x.damage.vtol    = 72
		end

		x = w.aa_missiles
		if x then
			x.range          = 1400
			x.reloadtime     = 0.5
			x.weaponvelocity = 1400
			x.damage         = x.damage or {}
			x.damage.vtol    = 300
		end
	end
end

-- All three faction T2 air constructors available from every T3 air factory.
-- Preserve all existing aircraft build options.
local airCons = {"armaca", "coraca", "legaca"}
for _, factoryID in ipairs({"armapt3", "corapt3", "legapt3"}) do
  local factory = U[factoryID]
  if factory then
    factory.buildoptions = factory.buildoptions or {}
    for _, conID in ipairs(airCons) do
      if U[conID] then
        local found = false
        for _, existing in ipairs(factory.buildoptions) do
          if existing == conID then found = true; break end
        end
        if not found then table.insert(factory.buildoptions, conID) end
      end
    end
  end
end

-- Explicitly restore T3 air labs on each faction's T2 air, bot and vehicle constructors.
-- Guard missing definitions and avoid duplicating any existing build option.
for _,f in ipairs({"arm","cor","leg"}) do
  local lab=f.."apt3"
  if U[lab] then
    for _,kind in ipairs({"aca","ack","acv"}) do
      local con=U[f..kind]
      if con then
        con.buildoptions=con.buildoptions or {}
        local found=false
        for _,id in ipairs(con.buildoptions) do
          if id==lab then found=true; break end
        end
        if not found then table.insert(con.buildoptions,lab) end
      end
    end
  end
end
