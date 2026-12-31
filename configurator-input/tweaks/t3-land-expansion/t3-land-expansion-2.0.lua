-- T3 Land Expansion v2.0 (Tyleno)
local U=UnitDefs
local K={
m="metalcost",e="energycost",bt="buildtime",hp="health",s="speed",tr="turnrate",
acc="maxacc",dec="maxdec",los="sightdistance",radar="radardistance",
move="movementclass",slope="maxslope",depth="maxwaterdepth",
tip="turninplace",angle="turninplaceanglelimit",limit="turninplacespeedlimit",
obj="objectname",pic="buildpic",icon="icontype",offset="collisionvolumeoffsets",
scales="collisionvolumescales",vol="collisionvolumetype",
r="range",rl="reloadtime",ep="energypershot",aoe="areaofeffect",
crater="craterareaofeffect",edge="edgeeffectiveness",vel="weaponvelocity",
sv="startvelocity",wa="weaponacceleration",sa="sprayangle",ac="accuracy",
tc="onlytargetcategory",bad="badtargetcategory",d="default",sh="shields",com="commanders",
}
local function set(t,p)
if t and p then for k,v in pairs(p) do t[K[k] or k]=v end end
end
local function cp(t)
t.customparams=t.customparams or {}
return t.customparams
end
local function copy(t,seen)
if not(type(t)=="table") then return t end
seen=seen or {};if seen[t] then return seen[t] end
local n={};seen[t]=n
for k,v in pairs(t) do n[copy(k,seen)]=copy(v,seen) end
return n
end
local function unit(id,p)
local u=U[id];set(u,p);return u
end
local function label(u,n,t,r)
u.name=n;u.description=t
local c=cp(u)
c.i18n_en_humanname=n;c.i18n_en_tooltip=t;c.techlevel=3;c.unitgroup="weapon"
if r then c.maxrange=tostring(r) end
end
local function gun(u,id,p,d)
local w=u and u.weapondefs and u.weapondefs[id]
if w then
set(w,p)
if d then w.damage=w.damage or {};set(w.damage,d) end
end
return w
end
local function wreck(u,d,h)
local f=u and u.featuredefs
if f then set(f.dead,{metal=d});if h then set(f.heap,{metal=h}) end end
end
local function add(b,id)
local f=U[b]
if f and U[id] then
f.buildoptions=f.buildoptions or {}
for _,v in ipairs(f.buildoptions) do if v==id then return end end
table.insert(f.buildoptions,id)
end
end
local function arm(id,surface)
add("armshltx",id)
if not surface then add("armshltxuw",id) end
add("armgant",id)
if not surface then add("armgantuw",id) end
end
local function corona(id)
add("corgant",id);add("corgantuw",id)
end
local function aim(u,i,p)
if u and u.weapons then set(u.weapons[i],p) end
end
-- Armada
local u=unit("armrattet4",{m=40000,e=750000,bt=420000,hp=110000,mass=1000000,s=27,tr=170,acc=.016,dec=.095,footprintx=5,footprintz=5,move="EPICVEH",slope=10,depth=12,tip=true,angle=360,limit=1,los=650,pic="scavengers/armrattet4.DDS",obj="Units/scavboss/armrattet4.s3o",script="Units/scavboss/armrattet4.cob"})
local w
if u then
label(u,"Ratte","Arm T3 very-heavy assault tank. Mobile line-breaker with heavy energy-fed plasma cannon.")
set(cp(u),{firingceg="barrelshot-large",weapon1turretx=45,weapon1turrety=80})
w=gun(u,"arm_bosscannon",{name="Heavy Energy Plasma Cannon",r=1050,rl=1.6,ep=3000,vel=475,aoe=300,crater=300,edge=.15,impulsefactor=.18,size=4,sa=900,ac=100,targetmoveerror=.25,projectiles=5},{d=1500,com=400,sh=750,subs=50})
if w then w.sprayAngle=nil end
aim(u,1,{def="ARM_BOSSCANNON",bad="VTOL",tc="NOTSUB"})
arm("armrattet4")
end
u=unit("armpwt4",{m=6000,e=120000,bt=100000,hp=22000,s=105,tr=1200,acc=.55,dec=.95})
if u then
label(u,"Epic Pawn","Arm fast T3 assault raider. Mobile pressure unit and eco sink.")
gun(u,"emg",{ep=100,r=525,rl=.16667},{d=210,com=52,sh=91,vtol=52})
wreck(u,3000);arm("armpwt4")
end
u=unit("armvadert4",{m=12000,e=350000,bt=180000,hp=60000,mass=500000,s=45,tr=350,acc=.08,dec=.22,los=650,slope=32,depth=112,canselfdestruct=true,explodeas="advancedFusionExplosion",selfdestructas="advancedFusionExplosionSelfd"})
if u then
label(u,"Epic Tumbleweed","Arm T3 tactical rolling bomb. Siege breaker and anti-blob suicide unit.")
arm("armvadert4")
end
local function hover(u,p)
set(u,{mass=1200000,canfly=false,canmove=true,category="SURFACE",move="HHOVER4",slope=16,depth=0,tr=135,acc=.015,dec=.05,tip=true,angle=90,limit=1.122})
set(u,p)
u.sfxtypes=u.sfxtypes or {};u.sfxtypes.explosiongenerators={"custom:barrelshot-large"}
end
local ship=U.armbats
if U.armfepocht4 and ship and ship.weapondefs and ship.weapondefs.arm_bats then
u=copy(U.armfepocht4)
hover(u,{m=16000,e=450000,bt=240000,hp=40000,s=36,los=900,radar=1500,pic="ARMBATS.DDS",icon="armbats",obj="Units/ARMBATS.s3o",script="Units/ARMBATS.cob",collide=true,offset="-1 -10 4",scales="63 63 144",vol="CylZ"})
label(u,"Leviathan","T3 Hover Siege Dreadnought");cp(u).subfolder="ArmShips/T3"
w=copy(ship.weapondefs.arm_bats)
set(w,{r=2000,rl=6.5,ep=4000,aoe=340,crater=220,edge=.55,impulsefactor=.18,vel=650,sv=650,wa=0,gravityaffected="true",mygravity=.11,ac=90,targetmoveerror=.18,tolerance=4000})
w.damage={default=1950,shields=2925,subs=390,vtol=422}
u.weapondefs={arm_bats=w}
u.weapons={{badtargetcategory="VTOL",def="ARM_BATS",fastautoretargeting=true,onlytargetcategory="SURFACE"},{def="ARM_BATS",fastautoretargeting=true,maindir="0 0 1",maxangledif=270,onlytargetcategory="SURFACE"}}
if ship.featuredefs then u.featuredefs=copy(ship.featuredefs) end
wreck(u,8000,4000);U.armsupermauser=u;arm("armsupermauser")
end
if U.legcomt2def and U.armbanth and U.armmav and U.armthor then
u=table.copy(U.legcomt2def)
table.mergeInPlace(u,U.armbanth,true)
local c=cp(u)
for _,lang in ipairs({"en","fr","de","es"}) do
c["i18n_"..lang.."_humanname"]="Riot Titan"
c["i18n_"..lang.."_tooltip"]="Heavy-Shielded Riot Mech"
end
c.iscommander=nil;u.showplayername=nil;u.hidedamage=nil
set(u,{icon="armbanth",builder=false,workertime=0,terraformspeed=0,buildoptions={},cancapture=false,capturable=true,reclaimable=true,metalmake=0,energymake=0,energystorage=0,m=u.metalcost*1.4,e=u.energycost*2.5,bt=u.buildtime*1.95,radar=0,sonardistance=0,explodeas="mistexploxxl"})
c.paralyzemultiplier=.2
local function round10(n) return math.floor(n*.1)*10 end
local wd=u.weapondefs
local sh=wd.repulsor.shield
sh.force=5;sh.power=math.floor(u.health*.3335*.01)*100
sh.powerregen=sh.power*.02;sh.powerregenenergy=sh.powerregen*5;sh.intercepttype=65535
local a=wd.armbantha_fire
for k in pairs(a) do a[k]=nil end
table.mergeInPlace(a,U.armmav.weapondefs.armmav_weapon,true)
set(a,{projectiles=4,sa=1800,vel=a.weaponvelocity*1.5,rl=a.reloadtime*.75,r=500,soundstart="kroggie2xs"})
aim(u,1,{bad="VTOL GROUNDSCOUT",tc="SURFACE"})
local l=wd.tehlazerofdewm
table.mergeInPlace(l,U.armthor.weapondefs.thunder,true)
l.beamtime=nil
set(l,{collidefriendly=false,burst=15,burstburstrate=.03333,rl=.5,ep=l.energypershot*2,r=round10(c.shield_radius*1.4)})
local d=round10(l.damage.default*.325)
set(l.damage,{d=d,com=d,vtol=d})
aim(u,3,{def=U.legcomt2def.weapons[3].def,bad="VTOL GROUNDSCOUT",tc="SURFACE EMPABLE"})
w=wd.empgrenade
set(w,{projectiles=3,sa=3600,commandfire=false,rl=w.reloadtime*1.5,r=a.range,vel=a.weaponvelocity*.5,soundstart="lasfirerb"})
w.damage.default=10000
U.armbanthx=u;arm("armbanthx")
end
if U.armsupermauser then U.armsupermauser.icontype="armbats" end
u=unit("armsptkt4",{e=100000,bt=100000,s=48})
w=gun(u,"adv_rocket",{r=1150,rl=7.2,sv=180,wa=125,flighttime=5.5},{d=750})
if w then cp(w).overrange_distance=1325 end
arm("armsptkt4")
u=unit("armmygalomorph",{hp=38000,s=48})
gun(u,"plasma_big",{r=550},{d=125})
gun(u,"plasma_small",{r=550},{d=65})
w=gun(u,"lightning",{r=360},{d=35})
if w then cp(w).spark_range="90" end
arm("armmygalomorph")
u=unit("armdronecarryland",{m=3500,e=60000,bt=65000,hp=9000,s=42,tr=180})
w=gun(u,"plasma")
if w then cp(w).controlradius=1400 end
arm("armdronecarryland",true)
u=unit("armmeatball",{bt=75000,hp=12000,s=48})
w=gun(u,"armmech_cannon",{r=1000,rl=.5,vel=700},{d=325})
if w then aim(u,1,{def="ARMMECH_CANNON"}) end
gun(u,"armamph_missile",{r=700},{vtol=150});wreck(u,1500,750);arm("armmeatball")
u=unit("armassimilator",{m=3000,e=60000,hp=10000,s=66})
gun(u,"machinegun",{r=850,vel=1400})
aim(u,1,{bad="SURFACE"});wreck(u,1500,750);arm("armassimilator")
-- Cortex
u=unit("corves",{m=35000,e=650000,bt=430000,hp=130000,s=24})
if u then
label(u,"Vesuvius","Superheavy assault tank with heavy plasma, missiles and flamethrower.",1000)
gun(u,"corlevlr_weapon",{r=1000,rl=4.5,aoe=380,edge=.5,ep=1500,vel=450},{d=10500,sh=4500,com=1500,subs=500})
gun(u,"banisher",{rl=6},{d=1500});gun(u,"flamethrower",{r=450})
wreck(u,17500,8750)
end
corona("corves")
u=unit("corakt4",{m=7500,e=160000,bt=125000,hp=27000,s=84})
if u then
label(u,"Epic Grunt","Durable experimental assault bot with sustained laser fire.",600)
gun(u,"gator_laser",{r=600,rl=.1,ep=0},{d=135,vtol=25})
wreck(u,3750,1875)
end
corona("corakt4")
if U.corbats then
u=copy(U.corbats)
hover(u,{m=18000,e=500000,bt=260000,hp=45000,s=32,floater=false,minwaterdepth=0,pic="CORBATS.DDS",icon="corbats",obj="Units/CORBATS.s3o",script="Units/CORBATS.cob",offset="0 -15 2",scales="62 62 148",vol="CylZ"})
label(u,"Tyrant","T3 hover siege dreadnought with heavy long-range bombardment and close-defense laser.",1850)
cp(u).subfolder="CorVehicles/T3"
gun(u,"cor_bats",{name="Tyrant Siege Cannon",r=1850,rl=6.5,ep=3500,aoe=280,crater=280,edge=.35,vel=600,ac=250},{d=1600,sh=2500,subs=250,vtol=65})
gun(u,"cor_batslaser",{name="Close Defense Laser",r=650,rl=.95,ep=80},{d=350,vtol=65})
wreck(u,9000,4500);U.corsuperquaker=u
end
corona("corsuperquaker")
if U.corkarg then
u=copy(U.corkarg)
set(u,{m=12000,e=250000,bt=180000,hp=42000,s=65,tr=900,acc=.18,dec=.45,pic="CORKARG.DDS",icon="corkarg"})
label(u,"Core Hunter","Heavy all-terrain flanking mech with rapid guided missiles and shoulder AA.",500)
w=gun(u,"super_missile",{r=500,rl=.33333,aoe=80,ep=120},{d=650,sh=500,com=650,subs=200,vtol=100})
if w then cp(w).overrange_distance=575 end
gun(u,"karg_shoulder",{r=700,rl=.6,ep=0},{vtol=180})
aim(u,1,{tc="SURFACE"});aim(u,2,{tc="VTOL"})
wreck(u,6000,3000);U.corhunter=u
end
corona("corhunter")
u=unit("corkarganetht4",{m=14000,e=180000,bt=210000,hp=56000,s=36})
if u then
label(u,"Epic Karganeth","Heavy all-terrain missile support mech with long-range anti-air.",850)
w=gun(u,"super_missile",{r=850,rl=.4,aoe=128,ep=0},{d=800,sh=600})
if w then cp(w).overrange_distance=978 end
gun(u,"karg_shoulder",{r=1050,rl=2,aoe=80},{vtol=750})
aim(u,1,{tc="SURFACE"});aim(u,2,{tc="VTOL"})
wreck(u,7000)
end
corona("corkarganetht4")
u=unit("corthermite",{bt=150000})
if u then cp(u).techlevel=3 end
add("corgant","corthermite")
-- Legion
local function leg(id,p,n,t)
local u=unit(id,p)
if u then
local c=cp(u);c.techlevel=3;c.subfolder="Legion/T3"
if n then
u.name=n;u.description=t;u.icontype=id
c.i18n_en_humanname=n;c.i18n_en_tooltip=t
end
end
add("leggant",id)
return u
end
u=leg("legbunk",{m=5000,e=150000,bt=140000,hp=22000,s=76,tr=800,acc=.18,dec=.65,los=650,radar=900},"Legion Breaker Bunker","Fast experimental linebreaker with penetrating railgun and close-range piledriver.")
gun(u,"aimhull",nil,{d=0})
gun(u,"railgunt2",{r=650,rl=2.5,aoe=48},{d=1250,vtol=0,subs=0,lboats=280})
gun(u,"piledriver",{r=200,rl=1.5,vel=850},{d=700,vtol=0,subs=0,lboats=280})
u=leg("legsrailt4",{m=21000,e=500000,bt=350000,hp=40000,s=31,tr=260,acc=.025,dec=.08,los=900,radar=1400},"Legion Arquebus Prime","Experimental long-range rail sniper.")
w=gun(u,"railgunt2",{r=1750,rl=8,stockpile=false,ac=0,sa=0,vel=4500,turret=true},{d=28000,com=9000,vtol=50,subs=0,lboats=12000})
if w then
w.stockpiletime=nil
if w.customparams then w.customparams.stockpilelimit=nil end
end
u=leg("legpede",{canattack=true,m=14000,e=260000,bt=220000,hp=45000,s=51,tr=320,acc=.04,dec=.2,los=850,radar=1100},"Legion Mukade Prime","Experimental multi-weapon anti-swarm assault centipede.")
gun(u,"adv_rocket",{r=760,rl=3.2,burst=4,aoe=120,vel=650,sv=250,wa=150,flighttime=4.5},{d=520,subs=120,vtol=80})
gun(u,"armmg_weapon",{r=620,rl=.6,burst=8,aoe=24,vel=1100},{d=65,vtol=35,com=20})
gun(u,"railgunt2",{r=950,rl=4.5,vel=3600},{d=1100,com=350,vtol=100})
u=leg("legelrpcmech",{hp=22000,s=27})
gun(u,"shocker_low",{ac=225,sa=225,rl=12.5},{d=750,sh=750,subs=150})
gun(u,"cluster_munition",{aoe=125},{d=125,subs=30,vtol=30})
u=leg("leggobt3",{m=4200,e=85000,bt=90000,hp=18000,s=90})
gun(u,"semiauto",nil,{d=200});wreck(u,2100,1050)
 