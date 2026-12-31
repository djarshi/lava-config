-- T3 Land Expansion v2.5 (Tyleno)
local U=UnitDefs
local F="weapondefs"
local X="damage"
local O="buildoptions"
local Q="customparams"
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
local function S(t,p)
if t and p then for k,v in pairs(p) do t[K[k] or k]=v end end
end
local function P(t)
t[Q]=t[Q] or {}
return t[Q]
end
local function C(t,seen)
if not(type(t)=="table") then return t end
seen=seen or {};if seen[t] then return seen[t] end
local n={};seen[t]=n
for k,v in pairs(t) do n[C(k,seen)]=C(v,seen) end
return n
end
local function D(id,p)
local u=U[id];S(u,p);return u
end
local function L(u,n,t,r)
u.name=n;u.description=t
local c=P(u)
c.i18n_en_humanname=n;c.i18n_en_tooltip=t;c.techlevel=3;c.unitgroup="weapon"
if r then c.maxrange=tostring(r) end
end
local function G(u,id,p,d)
local w=u and u[F] and u[F][id]
if w then
S(w,p)
if d then w[X]=w[X] or {};S(w[X],d) end
end
return w
end
local function W(u,d,h)
local f=u and u.featuredefs
if f then S(f.dead,{metal=d});if h then S(f.heap,{metal=h}) end end
end
local function B(b,id)
local f=U[b]
if f and U[id] then
f[O]=f[O] or {}
for _,v in ipairs(f[O]) do if v==id then return end end
table.insert(f[O],id)
end
end
local function A(id,surface)
B("armshltx",id)
if not surface then B("armshltxuw",id) end
B("armgant",id)
if not surface then B("armgantuw",id) end
end
local function R(id)
B("corgant",id);B("corgantuw",id)
end
local function I(u,i,p)
if u and u.weapons then S(u.weapons[i],p) end
end
local u=D("armrattet4",{m=40000,e=750000,bt=420000,hp=110000,mass=1000000,s=27,tr=170,acc=.016,dec=.095,footprintx=5,footprintz=5,move="EPICVEH",slope=10,depth=12,tip=true,angle=360,limit=1,los=650,pic="scavengers/armrattet4.DDS",obj="Units/scavboss/armrattet4.s3o",script="Units/scavboss/armrattet4.cob"})
local w
if u then
L(u,"Ratte","Arm T3 very-heavy assault tank. Mobile line-breaker with heavy energy-fed plasma cannon.")
S(P(u),{firingceg="barrelshot-large",weapon1turretx=45,weapon1turrety=80})
w=G(u,"arm_bosscannon",{name="Heavy Energy Plasma Cannon",r=1050,rl=1.6,ep=3000,vel=475,aoe=300,crater=300,edge=.15,impulsefactor=.18,size=4,sa=900,ac=100,targetmoveerror=.25,projectiles=5},{d=1500,com=400,sh=750,subs=50})
if w then w.sprayAngle=nil end
I(u,1,{def="ARM_BOSSCANNON",bad="VTOL",tc="NOTSUB"})
A("armrattet4")
end
u=D("armpwt4",{m=6000,e=120000,bt=100000,hp=22000,s=105,tr=1200,acc=.55,dec=.95})
if u then
L(u,"Epic Pawn","Arm fast T3 assault raider. Mobile pressure unit and eco sink.")
G(u,"emg",{ep=100,r=525,rl=.16667},{d=210,com=52,sh=91,vtol=52})
W(u,3000);A("armpwt4")
end
u=D("armvadert4",{m=12000,e=350000,bt=180000,hp=60000,mass=500000,s=45,tr=350,acc=.08,dec=.22,los=650,slope=32,depth=112,canselfdestruct=true,explodeas="advancedFusionExplosion",selfdestructas="advancedFusionExplosionSelfd"})
if u then
L(u,"Epic Tumbleweed","Arm T3 tactical rolling bomb. Siege breaker and anti-blob suicide unit.")
A("armvadert4")
local ok,b=pcall(function()
local e=setmetatable({},{__index=VFS.Include("gamedata/system.lua")});e._G=e
local t=VFS.Include("weapons/Unit_Explosions.lua",e,VFS_MODES or(VFS.MAP..VFS.MOD..VFS.BASE))
for k,v in pairs(t) do
if type(k)=="string" and k:lower()=="advancedfusionexplosionselfd" and type(v)=="table" then return C(v) end
end
end)
if ok and b then
for k,v in pairs(b) do
if type(k)=="string" and k:lower()=="areaofeffect" and type(v)=="number" and v>0 then
b[k]=math.floor(v*1.5+0.5)
u[F]=u[F] or {}
u[F].epicselfd=b
u.selfdestructas="armvadert4_epicselfd"
end
end
end
end
local function H(u,p)
S(u,{mass=1200000,canfly=false,canmove=true,category="SURFACE",move="HHOVER4",slope=16,depth=0,tr=135,acc=.015,dec=.05,tip=true,angle=90,limit=1.122})
S(u,p)
u.sfxtypes=u.sfxtypes or {};u.sfxtypes.explosiongenerators={"custom:barrelshot-large"}
end
local ship=U.armbats
if U.armfepocht4 and ship and ship[F] and ship[F].arm_bats then
u=C(U.armfepocht4)
H(u,{m=18000,e=500000,bt=270000,hp=40000,s=36,los=900,radar=1500,pic="ARMBATS.DDS",icon="armbats",obj="Units/ARMBATS.s3o",script="Units/ARMBATS.cob",collide=true,offset="-1 -10 4",scales="63 63 144",vol="CylZ"})
L(u,"Leviathan","T3 Hover Siege Dreadnought",1850);P(u).subfolder="ArmShips/T3"
w=C(ship[F].arm_bats)
S(w,{r=1850,rl=6.5,ep=4000,aoe=340,crater=220,edge=.55,impulsefactor=.18,vel=650,sv=650,wa=0,gravityaffected="true",mygravity=.11,ac=90,targetmoveerror=.18,tolerance=4000})
w[X]={default=1950,shields=2925,subs=390,vtol=422}
u[F]={arm_bats=w}
u.weapons={{badtargetcategory="VTOL",def="ARM_BATS",fastautoretargeting=true,onlytargetcategory="SURFACE"},{def="ARM_BATS",fastautoretargeting=true,maindir="0 0 1",maxangledif=270,onlytargetcategory="SURFACE"}}
if ship.featuredefs then u.featuredefs=C(ship.featuredefs) end
W(u,8000,4000);U.armsupermauser=u;A("armsupermauser")
end
if U.legcomt2def and U.armbanth and U.armmav and U.armthor then
u=table.copy(U.legcomt2def)
table.mergeInPlace(u,U.armbanth,true)
local c=P(u)
for _,lang in ipairs({"en","fr","de","es"}) do
c["i18n_"..lang.."_humanname"]="Riot Titan"
c["i18n_"..lang.."_tooltip"]="Heavy-Shielded Riot Mech"
end
c.iscommander=nil;u.showplayername=nil;u.hidedamage=nil
S(u,{icon="armbanth",builder=false,workertime=0,terraformspeed=0,buildoptions={},cancapture=false,capturable=true,reclaimable=true,metalmake=0,energymake=0,energystorage=0,m=u.metalcost*1.4,e=u.energycost*2.5,bt=u.buildtime*1.95,radar=0,sonardistance=0,explodeas="mistexploxxl"})
c.paralyzemultiplier=.2
local function round10(n) return math.floor(n*.1)*10 end
local wd=u[F]
local sh=wd.repulsor.shield
sh.force=5;sh.power=math.floor(u.health*.3335*.01)*100
sh.powerregen=sh.power*.02;sh.powerregenenergy=sh.powerregen*5;sh.intercepttype=65535
local a=wd.armbantha_fire
for k in pairs(a) do a[k]=nil end
table.mergeInPlace(a,U.armmav[F].armmav_weapon,true)
S(a,{projectiles=4,sa=1800,vel=a.weaponvelocity*1.5,rl=a.reloadtime*.75,r=500,soundstart="kroggie2xs"})
I(u,1,{bad="VTOL GROUNDSCOUT",tc="SURFACE"})
local l=wd.tehlazerofdewm
table.mergeInPlace(l,U.armthor[F].thunder,true)
l.beamtime=nil
S(l,{collidefriendly=false,burst=15,burstburstrate=.03333,rl=.5,ep=l.energypershot*2,r=round10(c.shield_radius*1.4)})
local d=round10(l[X].default*.325)
S(l[X],{d=d,com=d,vtol=d})
I(u,3,{def=U.legcomt2def.weapons[3].def,bad="VTOL GROUNDSCOUT",tc="SURFACE EMPABLE"})
w=wd.empgrenade
S(w,{projectiles=3,sa=3600,commandfire=false,rl=w.reloadtime*1.5,r=a.range,vel=a.weaponvelocity*.5,soundstart="lasfirerb"})
w[X].default=10000
U.armbanthx=u;A("armbanthx")
end
if U.armsupermauser then U.armsupermauser.icontype="armbats" end
u=D("armsptkt4",{e=100000,bt=100000,s=48})
w=G(u,"adv_rocket",{r=1150,rl=7.2,sv=180,wa=125,flighttime=5.5},{d=750})
if w then P(w).overrange_distance=1325 end
A("armsptkt4")
u=D("armmygalomorph",{hp=38000,s=48})
G(u,"plasma_big",{r=550},{d=125})
G(u,"plasma_small",{r=550},{d=65})
w=G(u,"lightning",{r=360},{d=35})
if w then P(w).spark_range="90" end
A("armmygalomorph")
u=D("armdronecarryland",{m=3500,e=60000,bt=65000,hp=9000,s=42,tr=180})
w=G(u,"plasma")
if w then P(w).controlradius=1400 end
A("armdronecarryland",true)
u=D("armmeatball",{bt=75000,hp=12000,s=48})
w=G(u,"armmech_cannon",{r=1000,rl=.5,vel=700},{d=325})
if w then I(u,1,{def="ARMMECH_CANNON"}) end
G(u,"armamph_missile",{r=700},{vtol=150});W(u,1500,750);A("armmeatball")
u=D("armassimilator",{m=3000,e=60000,hp=10000,s=66})
G(u,"machinegun",{r=850,vel=1400})
I(u,1,{bad="SURFACE"});W(u,1500,750);A("armassimilator")
u=D("corves",{m=35000,e=650000,bt=430000,hp=130000,s=24})
if u then
L(u,"Vesuvius","Superheavy assault tank with heavy plasma, missiles and flamethrower.",1000)
G(u,"corlevlr_weapon",{r=1000,rl=4.5,aoe=380,edge=.5,ep=1500,vel=450},{d=10500,sh=4500,com=1500,subs=500})
G(u,"banisher",{rl=6},{d=1500});G(u,"flamethrower",{r=450})
W(u,17500,8750)
end
R("corves")
u=D("corakt4",{m=7500,e=160000,bt=125000,hp=27000,s=84})
if u then
L(u,"Epic Grunt","Durable experimental assault bot with sustained laser fire.",600)
G(u,"gator_laser",{r=600,rl=.1,ep=0},{d=135,vtol=25})
W(u,3750,1875)
end
R("corakt4")
if U.corbats then
u=C(U.corbats)
H(u,{m=20000,e=550000,bt=290000,hp=45000,s=32,floater=false,minwaterdepth=0,pic="CORBATS.DDS",icon="corbats",obj="Units/CORBATS.s3o",script="Units/CORBATS.cob",offset="0 -15 2",scales="62 62 148",vol="CylZ"})
L(u,"Tyrant","T3 hover siege dreadnought with heavy long-range bombardment and close-defense laser.",1700)
P(u).subfolder="CorVehicles/T3"
G(u,"cor_bats",{name="Tyrant Siege Cannon",r=1700,rl=6.5,ep=3500,aoe=280,crater=280,edge=.35,vel=600,ac=250},{d=1600,sh=2500,subs=250,vtol=65})
G(u,"cor_batslaser",{name="Close Defense Laser",r=650,rl=.95,ep=80},{d=350,vtol=65})
W(u,9000,4500);U.corsuperquaker=u
end
R("corsuperquaker")
if U.corkarg then
u=C(U.corkarg)
S(u,{m=12000,e=250000,bt=180000,hp=42000,s=65,tr=900,acc=.18,dec=.45,pic="CORKARG.DDS",icon="corkarg"})
L(u,"Core Hunter","Heavy all-terrain flanking mech with rapid guided missiles and shoulder AA.",500)
w=G(u,"super_missile",{r=500,rl=.33333,aoe=80,ep=120},{d=650,sh=500,com=650,subs=200,vtol=100})
if w then P(w).overrange_distance=575 end
G(u,"karg_shoulder",{r=700,rl=.6,ep=0},{vtol=180})
I(u,1,{tc="SURFACE"});I(u,2,{tc="VTOL"})
W(u,6000,3000);U.corhunter=u
end
R("corhunter")
u=D("corkarganetht4",{m=14000,e=180000,bt=210000,hp=56000,s=36})
if u then
L(u,"Epic Karganeth","Heavy all-terrain missile support mech with long-range anti-air.",850)
w=G(u,"super_missile",{r=850,rl=.4,aoe=128,ep=0},{d=800,sh=600})
if w then P(w).overrange_distance=978 end
G(u,"karg_shoulder",{r=1050,rl=2,aoe=80},{vtol=750})
I(u,1,{tc="SURFACE"});I(u,2,{tc="VTOL"})
W(u,7000)
end
R("corkarganetht4")
u=D("corthermite",{bt=150000})
if u then P(u).techlevel=3 end
B("corgant","corthermite")
local function J(id,p,n,t)
local u=D(id,p)
if u then
local c=P(u);c.techlevel=3;c.subfolder="Legion/T3"
if n then
u.name=n;u.description=t;u.icontype=id
c.i18n_en_humanname=n;c.i18n_en_tooltip=t
end
end
B("leggant",id)
return u
end
B("leggant","legbunk")
u=J("legsrailt4",{m=21000,e=500000,bt=350000,hp=40000,s=31,tr=260,acc=.025,dec=.08,los=900,radar=1400},"Legion Arquebus Prime","Experimental long-range rail sniper.")
w=G(u,"railgunt2",{r=1750,rl=8,stockpile=false,ac=0,sa=0,vel=4500,turret=true},{d=28000,com=9000,vtol=50,subs=0,lboats=12000})
if w then
w.stockpiletime=nil
if w[Q] then w[Q].stockpilelimit=nil end
end
u=J("legpede",{canattack=true,m=14000,e=260000,bt=220000,hp=45000,s=51,tr=320,acc=.04,dec=.2,los=850,radar=1100},"Legion Mukade Prime","Experimental multi-weapon anti-swarm assault centipede.")
G(u,"adv_rocket",{r=760,rl=3.2,burst=4,aoe=120,vel=650,sv=250,wa=150,flighttime=4.5},{d=520,subs=120,vtol=80})
G(u,"armmg_weapon",{r=620,rl=.6,burst=8,aoe=24,vel=1100},{d=65,vtol=35,com=20})
G(u,"railgunt2",{r=950,rl=4.5,vel=3600},{d=1100,com=350,vtol=100})
u=J("legelrpcmech",{m=14500,e=280000,bt=245000,hp=26000,s=27})
G(u,"shocker_low",{ac=175,sa=175,r=3100,rl=12.5},{d=1250,sh=1750,subs=150})
G(u,"cluster_munition",{aoe=125},{d=160,subs=30,vtol=30})
u=J("leggobt3",{m=4200,e=85000,bt=90000,hp=18000,s=90})
G(u,"semiauto",nil,{d=200});W(u,2100,1050)
D("legeshotgunmech",{m=6500})
u=U.legeheatraymech
if u then
local r={[800]=900,[550]=600}
for _,w in pairs(u[F] or {}) do w.range=r[w.range] or w.range end
if u[Q] and tonumber(u[Q].maxrange)==800 then u[Q].maxrange="900" end
end
