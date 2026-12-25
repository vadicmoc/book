if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
    util.AddNetworkString("Snowgrave_FX")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name37737"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.03, 0.03, 0.02), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name37737+"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.02, 0.02, 0.02), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name37737++"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(-0.051, -0.688, -1.054), angle = Angle(-11.057, 40.755, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(-0.856, 0.298, -1.038), angle = Angle(-11.057, 135.849, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(0.941, 0.407, -1.037), angle = Angle(-11.057, -43.019, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(0.889, -0.522, -1.034), angle = Angle(-11.057, -2.264, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(0.115, 1.25, -1.026), angle = Angle(-11.057, -135.849, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(0.924, 1.264, -1.036), angle = Angle(-11.057, -90, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(-0.785, -0.579, -1.041), angle = Angle(-11.057, 90, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name37737", pos = Vector(-0.699, 1.135, -1.033), angle = Angle(-11.057, -180, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name37737"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.03, 0.03, 0.02), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name37737+"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.02, 0.02, 0.02), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name37737++"] = { type = "Model", model = "models/mechanics/solid_steel/sheetmetal_box_4.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1.685), angle = Angle(0, 45, 0), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(-0.051, -0.688, -1.054), angle = Angle(-11.057, 40.755, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(-0.856, 0.298, -1.038), angle = Angle(-11.057, 135.849, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(0.941, 0.407, -1.037), angle = Angle(-11.057, -43.019, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(0.889, -0.522, -1.034), angle = Angle(-11.057, -2.264, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(0.115, 1.25, -1.026), angle = Angle(-11.057, -135.849, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(0.924, 1.264, -1.036), angle = Angle(-11.057, -90, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371++++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(-0.785, -0.579, -1.041), angle = Angle(-11.057, 90, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name377371+++++++"] = { type = "Model", model = "models/phxtended/tri2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name37737", pos = Vector(-0.699, 1.135, -1.033), angle = Angle(-11.057, -180, -11.321), size = Vector(0.01, 0.01, 0.01), color = Color(0, 229, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Ice Shock"
SWEP.Purpose = "Freeze enemies. Kills turn them into explosive ice statues."
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.SubCategory = "Combat"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6
SWEP.Cooldown = 2
SWEP.Count = 0 

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self:GetNextPrimaryFire() > CurTime() then return end

    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

    -- 💠 Мана
    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            ply:EmitSound("buttons/button10.wav")
            return
        end
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end

    ply:EmitSound("weapons/snd_icespell.ogg", 100, 110)

    local pos = ply:GetShootPos()
    local forward = ply:GetAimVector()
    local snowPos = pos + forward * 100

    if SERVER then
        net.Start("Snowgrave_FX")
            net.WriteVector(snowPos)
        net.Broadcast()
    end

    -- Классы, которые НЕЛЬЗЯ бить снежком (постройки).
    -- Крипы (NextBot) — бьём. Игроки/NPC — бьём.
    local BLOCKED_CLASSES = {
        ["thaum_tower"]    = true,
        ["thaum_fountain"] = true,
        ["thaum_avanpost"] = true,
        ["thaum_forge"]    = true,
        ["thaum_sanctum"]  = true,
        ["thaum_altar"]    = true,
        ["thaum_portal"]   = true,
        ["thaum_observer"] = true,
        ["thaum_ward"]     = true,
    }

    for _, ent in ipairs(ents.FindInSphere(pos + forward * 100, 100)) do
        if not IsValid(ent) then continue end
        if ent == ply then continue end
        if ent:IsWorld() then continue end

        local cls = ent:GetClass()
        if BLOCKED_CLASSES[cls] then continue end

        -- Бьём игроков, NPC и крипов BookDota.
        local isCreep = ent.CreepClass ~= nil
        if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() or isCreep) then continue end
        if not ent.TakeDamageInfo then continue end

        local dir = (ent:WorldSpaceCenter() - pos):GetNormalized()
        if dir:Dot(forward) < 0.5 then continue end

        local powerTier = math.Clamp(tonumber(ply.LOTB_IceShockPowerTier) or 0, 0, 2)
        local damageMultiplier = 0.8 * (1 + powerTier * 0.14)
        local dmgAmount = math.random(24, 50) * damageMultiplier

        local dmg = DamageInfo()
        dmg:SetDamage(dmgAmount)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

        local hpBefore = ent:Health()

        ent:TakeDamageInfo(dmg)
        AddIceDamageFromDamageInfo(ent, dmg)
        if hpBefore > 0 and IsValid(ent) and ent:Health() <= 0 then
            self:RegisterIceShockKill(ply)
            self:CreateIceStatue(ent, ply)
        end
    end
end

function SWEP:RegisterIceShockKill(owner)
    if not IsValid(owner) then return end

    owner.LOTB_IceShockKills = (owner.LOTB_IceShockKills or 0) + 1
    owner.IceStatueCount = owner.LOTB_IceShockKills

    local kills = owner.LOTB_IceShockKills
    if kills == 10 then
        owner.LOTB_IceShockPowerTier = 1
        owner:ChatPrint("You became stronger.")
        timer.Simple(1.5, function()
            if IsValid(owner) then
                owner:EmitSound("weapons/snd_ominous.ogg", 100, 100)
            end
        end)
    elseif kills == 20 then
        owner.LOTB_IceShockPowerTier = 2
        owner:ChatPrint("You became stronger.")
        timer.Simple(1.5, function()
            if IsValid(owner) then
                owner:EmitSound("weapons/ominous_worse.ogg", 100, 100)
            end
        end)
    end
end

function SWEP:CreateIceStatue(victim, owner)
    if not IsValid(victim) then return end

    local statue = ents.Create("ice_statue")
    if not IsValid(statue) then return end

    statue:SetPos(victim:GetPos())
    statue:SetAngles(victim:GetAngles())
    statue:SetOwner(owner)

    statue.ModelToCopy = victim:GetModel()
    statue:Spawn()

    if victim:GetSequence() then
        statue:SetSequence(victim:GetSequence())
        statue:SetCycle(victim:GetCycle())
    end
	

end

if CLIENT then
    net.Receive("Snowgrave_FX", function()
        local pos = net.ReadVector()

        -- 1. Динамический всплеск света
        local dlight = DynamicLight(0)
        if dlight then
            dlight.pos = pos
            dlight.r = 100
            dlight.g = 200
            dlight.b = 255
            dlight.brightness = 4
            dlight.Size = 300
            dlight.Decay = 1000
            dlight.DieTime = CurTime() + 0.4
        end

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        -- 2. Вспышка / Шоквейв морозного ядра
        local flash = emitter:Add("effects/blueflare1", pos)
        if flash then
            flash:SetDieTime(0.25)
            flash:SetStartAlpha(255)
            flash:SetEndAlpha(0)
            flash:SetStartSize(10)
            flash:SetEndSize(180)
            flash:SetColor(150, 220, 255)
        end

        -- 3. Ледяной дым и туман
        for i = 1, 12 do
            local particle = emitter:Add("particle/particle_smokegrenade", pos + VectorRand() * 25)
            if particle then
                particle:SetVelocity(VectorRand() * 40 + Vector(0, 0, 30))
                particle:SetDieTime(math.Rand(0.6, 0.9))
                particle:SetStartAlpha(200)
                particle:SetEndAlpha(0)
                particle:SetStartSize(40)
                particle:SetEndSize(140)
                particle:SetRoll(math.Rand(0, 360))
                particle:SetRollDelta(math.Rand(-60, 60))
                particle:SetColor(140, 210, 255)
                particle:SetLighting(false)
            end
        end

        -- 4. Снежинки, кристаллы льда и летящие иголки
        for i = 1, 35 do
            local vel = VectorRand():GetNormalized() * math.Rand(100, 250)
            vel.z = vel.z + math.Rand(20, 60)

            local p = emitter:Add("effects/select_dot", pos + VectorRand() * 10)
            if p then
                p:SetVelocity(vel)
                p:SetAirResistance(150)
                p:SetGravity(Vector(0, 0, -200))
                p:SetDieTime(math.Rand(0.5, 1.2))
                p:SetStartAlpha(255)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(4, 8))
                p:SetEndSize(0)
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-200, 200))
                p:SetColor(200, 240, 255)
            end
        end

        -- 5. Быстро разлетающиеся ледяные искры
        for i = 1, 15 do
            local p = emitter:Add("effects/spark", pos)
            if p then
                p:SetVelocity(VectorRand() * 200 + Vector(0, 0, 50))
                p:SetDieTime(math.Rand(0.2, 0.4))
                p:SetStartAlpha(255)
                p:SetEndAlpha(0)
                p:SetStartLength(15)
                p:SetEndLength(0)
                p:SetStartSize(2)
                p:SetEndSize(0)
                p:SetColor(180, 230, 255)
            end
        end

        emitter:Finish()
    end)
end