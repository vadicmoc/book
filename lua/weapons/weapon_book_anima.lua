if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
	util.AddNetworkString("ChainPointsSync")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name6667"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.01, 0.048, 1.137), angle = Angle(33.962, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66676"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676+"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(33.962, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676++"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(40.755, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676+++"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(6.792, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name6667"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.01, 0.048, 1.137), angle = Angle(33.962, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66676"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676+"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(33.962, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676++"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(40.755, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_interiors/metalfence007a", skin = 0, bodygroup = {} },
	["element_name66676+++"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.077, 0.06, 0.045), angle = Angle(6.792, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} }
}








SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Anima Sola"
SWEP.Purpose = "Summon chains to hold your target. Chains last for 4.5 seconds, if nobody breaks them - they deal 22 damage. Chains can be broken by damaging target with 48 damage or by shooting under the target with 64 damage."
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.SubCategory = "Combat"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6

SWEP.Cooldown = 10

function SWEP:BreakChains(target)
if CLIENT then return end
    if not IsValid(target) then return end
    if not target.ChainActive then return end
local timerID = "ChainEffectLoop_" .. target:EntIndex()
timer.Remove(timerID)
    target.ChainActive = false
	if target.ChainRopes then
    for _, ent in ipairs(target.ChainRopes) do
        if IsValid(ent) then ent:Remove() end
    end
end
            

target.ChainRopes = nil
    if IsValid(target.ChainCore) then
        target.ChainCore:Remove()
    end
	if IsValid(target.ChainShieldProp) then
    target.ChainShieldProp:Remove()
end

target.ChainShieldProp = nil
    target.ChainCore = nil
  if IsValid(target.ChainProp) then
        target.ChainProp:Remove()
    end

    target.ChainProp = nil
    if target:IsPlayer() then
        target:SetMoveType(MOVETYPE_WALK)
    elseif target:IsNPC() then
        target:SetMoveType(MOVETYPE_STEP)
    end
	target.ChainFrozen = false
    target:EmitSound("physics/metal/metal_box_break2.wav")
end
local CHAIN_MODEL = "models/props_phx/construct/metal_dome360.mdl"
local CHAIN_MATERIAL = "models/props_interiors/metalfence007a"

function SWEP:ApplyChains(target)
if CLIENT then return end
    if not IsValid(target) then return end
    if target.ChainActive then return end

    local owner = self:GetOwner()
	    if self:GetNextPrimaryFire() > CurTime() then return end
		  if GetConVar("lotb_mana_system"):GetBool() then
        if owner:GetAmmoCount(self.AmmoType) < 6 then
            owner:EmitSound("buttons/button10.wav")
            return
        end
    end



    if GetConVar("lotb_mana_system"):GetBool() then
        owner:RemoveAmmo(6, self.AmmoType)
    end
    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

			    ApplyBookEffect(owner, "animacd", "Anima Sola Cooldown", 10, Color(155,155,155,255))
    timer.Simple(10,function()
        if IsValid(owner) then
            RemoveBookEffect(owner,"animacd")
        end
    end)
	 ApplyBookEffect(owner, "anima", "Anima Sola Active", 4.5, Color(195,195,195,255))
    timer.Simple(4.5,function()
        if IsValid(owner) then
            RemoveBookEffect(owner,"anima")
        end
    end)
    target.ChainActive = true
	if target:IsPlayer() then
	ApplyBookEffect(target, "animaactive", "Anima Sola", 4.5, Color(111, 111, 111, 255))
	end
	local timerID = "ChainEffectLoop_" .. target:EntIndex()

timer.Create(timerID, 0.5, 0, function()
    if not IsValid(target) then 
        timer.Remove(timerID) 
        return 
    end

    if not target.ChainActive then
        timer.Remove(timerID)
        return
    end

    target:EmitSound("player/footsteps/chainlink2.wav", 100, math.Rand(50,200))

    if target:IsPlayer() then
        target:ViewPunch(Angle(
            math.Rand(-20, -10),
            math.Rand(-10, 10),
            0
        ))
    end
end)

    target:SetMoveType(MOVETYPE_NONE)
if target:IsNPC() then
    target.ChainFrozen = true

    target.OldNPCState = target:GetNPCState()
    target:SetNPCState(NPC_STATE_NONE)
    target:SetSchedule(SCHED_IDLE_STAND)

    -- 🔥 главное: убить движение физически
    target:SetVelocity(Vector(0, 0, 0))
    target.loco = target.loco or target:GetPhysicsObject()

    if target.loco and target.loco:IsValid() then
        target.loco:SetVelocity(Vector(0, 0, 0))
    end
end
    target:EmitSound("physics/metal/chain_impact_soft1.wav")
	
	target:CallOnRemove("cleanup_chain_loop", function(ent)
    timer.Remove("ChainEffectLoop_" .. ent:EntIndex())
end)
if not _G.ChainPoints then
    _G.ChainPoints = {}
end

_G.ChainPoints[target] = {}
    local core = ents.Create("prop_dynamic")
    if not IsValid(core) then return end

    core:SetModel("models/props_c17/FurnitureTable001a.mdl")
    core:SetPos(target:GetPos() + Vector(0, 0, 10))
    core:Spawn()

    core:SetMoveType(MOVETYPE_NONE)
    core:SetSolid(SOLID_NONE)
    core:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	core:SetColor(Color(0,0,0,0))
	 core:SetRenderMode(RENDERMODE_TRANSALPHA)
    core.MaxHP = 100
    core.HP = 100

    core.Target = target
    target.ChainCore = core
	
local propp = ents.Create("prop_dynamic")
if not IsValid(propp) then return end

propp:SetModel(CHAIN_MODEL)
propp:SetPos(target:GetPos())
propp:Spawn()

propp:SetParent(target)

propp:SetMoveType(MOVETYPE_NONE)
propp:SetSolid(SOLID_NONE)
propp:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)

propp:SetMaterial(CHAIN_MATERIAL)
propp:SetColor(Color(255, 255, 255, 255))

target.ChainProp = propp
local shield = ents.Create("prop_physics")
if IsValid(shield) then
    shield:SetModel("models/hunter/plates/plate1x1.mdl")
    shield:SetPos(target:GetPos() + Vector(0, 0, 2))
    shield:SetAngles(Angle(0,0,0))
    shield:Spawn()

    shield:SetMoveType(MOVETYPE_NONE)
    shield:SetSolid(SOLID_VPHYSICS)

    shield:SetCollisionGroup(COLLISION_GROUP_WORLD)

    shield:SetNoDraw(true) 

    shield.ChainShieldHP = 0
    shield.Target = target

    target.ChainShieldProp = shield

target.ChainRopes = target.ChainRopes or {}

local function CreateAnchor(pos)
    local a = ents.Create("prop_physics")
    if not IsValid(a) then return nil end

    a:SetModel("models/hunter/plates/plate1x1.mdl")
    a:SetPos(pos)
    a:Spawn()

    a:SetNoDraw(true)
    a:SetSolid(SOLID_NONE)
    a:SetMoveType(MOVETYPE_NONE)
    a:SetCollisionGroup(COLLISION_GROUP_WORLD)

    return a
end

local function MakeRope(ent1, ent2, startPos, endPos)
    local rope = constraint.Rope(
    ent1,
    ent2,
    0, 0,
    startPos,
    endPos,
    400,   
    0,
    0,
    2,    
    "cable/cable2",
    false
)
    return rope
end

local pos = target:GetPos()

local offsets = {
    Vector(40, 40, 0),
    Vector(-40, 40, 0),
    Vector(40, -40, 0),
    Vector(-40, -40, 0),
}

for i, off in ipairs(offsets) do
    local groundTrace = util.TraceLine({
        start = pos + off + Vector(0,0,50),
        endpos = pos + off + Vector(0,0,-500),
        filter = target
    })

    local hitPos = groundTrace.HitPos
	 table.insert(_G.ChainPoints[target], hitPos) 
    local anchor = CreateAnchor(hitPos)
    if IsValid(anchor) then
        table.insert(target.ChainRopes, anchor)

        local rope = MakeRope(target, anchor, target:GetPos(), hitPos)
        if rope then
            table.insert(target.ChainRopes, rope)
        end
    end
end

    local shieldHookID = "ChainShieldDamage_" .. shield:EntIndex()

    hook.Add("EntityTakeDamage", shieldHookID, function(ent, dmginfo)
        if not IsValid(shield) then
            hook.Remove("EntityTakeDamage", shieldHookID)
            return
        end

        if ent ~= shield then return end

        if not IsValid(target) or not target.ChainActive then return end

        local dmg = dmginfo:GetDamage()
        if dmg <= 0 then return end

        shield.ChainShieldHP = shield.ChainShieldHP + dmg

        if IsValid(target) then
            target:EmitSound("physics/metal/metal_sheet_impact_bullet"..math.random(1,3)..".wav", 60, 120)
        end

     if shield.ChainShieldHP >= 64 then
    self:EndChains(target, owner, self)
    shield:Remove()
    return
end
    end)

    shield:CallOnRemove("cleanup_shield_hook", function()
        hook.Remove("EntityTakeDamage", shieldHookID)
    end)
end

    local hookID = "ChainCoreDamage_" .. core:EntIndex()

    hook.Add("EntityTakeDamage", hookID, function(ent, dmginfo)
        if not IsValid(core) then
            hook.Remove("EntityTakeDamage", hookID)
            return
        end

        if ent ~= core then return end

        local dmg = dmginfo:GetDamage()
        if dmg <= 0 then return end

        core.HP = core.HP - dmg

        if IsValid(core.Target) then
            core.Target:EmitSound("physics/metal/metal_sheet_impact_bullet"..math.random(1,3)..".wav", 60, 120)
        end

      if core.HP <= 0 then
    local t = core.Target

    if IsValid(t) then
        self:EndChains(t, owner, self)
    end
end


  
    end)

    core:CallOnRemove("cleanup_hook", function()
        hook.Remove("EntityTakeDamage", hookID)
    end)


    local owner = IsValid(self:GetOwner()) and self:GetOwner() or game.GetWorld()
    local inflictor = self
    local wep = self


target.ChainDamageTaken = 0

local dmgHookID = "ChainBreakOnDamage_" .. target:EntIndex()

hook.Add("EntityTakeDamage", dmgHookID, function(ent, dmginfo)
    if not IsValid(target) then
        hook.Remove("EntityTakeDamage", dmgHookID)
        return
    end

    if ent ~= target then return end
    if not target.ChainActive then return end

    local dmg = dmginfo:GetDamage()
    if dmg <= 0 then return end

    target.ChainDamageTaken = (target.ChainDamageTaken or 0) + dmg

    if target.ChainDamageTaken >= 48 then
    self:EndChains(target, owner, self)
    hook.Remove("EntityTakeDamage", dmgHookID)
end
end)

target:CallOnRemove("cleanup_chain_damage_hook", function()
    hook.Remove("EntityTakeDamage", dmgHookID)
end)


timer.Simple(4.5, function()
    if not IsValid(target) then return end
    if not target.ChainActive then return end
    if (target.ChainDamageTaken or 0) >= 48 then return end

    local owner = IsValid(self:GetOwner()) and self:GetOwner() or game.GetWorld()
    local inflictor = self

    local dmg = DamageInfo()
    dmg:SetDamage(22)
    dmg:SetAttacker(owner)
    dmg:SetInflictor(inflictor)
    dmg:SetDamageType(DMG_GENERIC)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

    target:TakeDamageInfo(dmg)

    self:EndChains(target, owner, inflictor)
end)
	

end


function SWEP:PrimaryAttack()
  if CLIENT then return end
    local ply = self:GetOwner()

    local tr = util.TraceLine({
        start = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * 3000,
        filter = ply
    })

    if IsValid(tr.Entity) and (tr.Entity:IsPlayer() or tr.Entity:IsNPC()) then
        self:ApplyChains(tr.Entity)
    end
	
	
end

if CLIENT then
hook.Add("PostDrawTranslucentRenderables", "ChainVisual_Global", function()
    for ply, points in pairs(_G.ChainPoints or {}) do
        if not IsValid(ply) then continue end

        local startPos = ply:GetPos() + Vector(0,0,40)

        render.SetMaterial(Material("cable/cable2"))

        for _, pos in ipairs(points) do
            render.DrawBeam(startPos, pos + Vector(0,0,5), 2, 0, 1, Color(0, 200, 255))
        end
    end
end)
end

function SWEP:EndChains(target, owner, inflictor)
    if not IsValid(target) then return end
    if not target.ChainActive then return end

    target.ChainActive = false
    target.ChainDamageTaken = 0

    timer.Remove("ChainEffectLoop_" .. target:EntIndex())

    if target:IsPlayer() then
        target:SetMoveType(MOVETYPE_WALK)
end
if target:IsNPC() then
    target:SetVelocity(Vector(0,0,0))

    if target.OldNPCState then
        target:SetNPCState(target.OldNPCState)
        target.OldNPCState = nil
    end

    target:SetSchedule(SCHED_IDLE_STAND)
end
target.ChainFrozen = false
    target:EmitSound("physics/metal/metal_box_break2.wav")

    if IsValid(target.ChainCore) then
        target.ChainCore:Remove()
    end
    target.ChainCore = nil

    if IsValid(target.ChainShieldProp) then
        target.ChainShieldProp:Remove()
    end
    target.ChainShieldProp = nil

    if IsValid(target.ChainProp) then
        target.ChainProp:Remove()
    end
    target.ChainProp = nil

    if target.ChainRopes then
        for _, ent in ipairs(target.ChainRopes) do
            if IsValid(ent) then ent:Remove() end
        end
    end
    target.ChainRopes = nil

    hook.Remove("EntityTakeDamage", "ChainBreakOnDamage_" .. target:EntIndex())
    hook.Remove("EntityTakeDamage", "ChainShieldDamage_" .. tostring(target:EntIndex()))
    hook.Remove("EntityTakeDamage", "ChainCoreDamage_" .. tostring(target:EntIndex()))
	
	if IsValid(owner) then
    RemoveBookEffect(owner, "anima")
end

if target:IsPlayer() then 
RemoveBookEffect(target, "animaactive")
end
end

hook.Add("Think", "AnimaSola_NPCFreezeFix", function()
    for _, ent in ipairs(ents.GetAll()) do
        if ent:IsNPC() and ent.ChainActive then

            ent:SetVelocity(Vector(0,0,0))

            if ent.loco then
                ent.loco:SetVelocity(Vector(0,0,0))
            end

            ent:SetSchedule(SCHED_IDLE_STAND)
        end
    end
end)