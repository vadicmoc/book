if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
    util.AddNetworkString("Snowgrave_FFX")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name62626"] = { type = "Model", model = "models/hunter/misc/cone4x2mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.063, 0.152, 0.588), angle = Angle(90, 0, 0), size = Vector(0.001, 0.02, 0.03), color = Color(120, 252, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name62626"] = { type = "Model", model = "models/hunter/misc/cone4x2mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.063, 0.152, 0.588), angle = Angle(90, 0, 0), size = Vector(0.001, 0.02, 0.03), color = Color(120, 252, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Snowgrave"
SWEP.Purpose = "Fatal."
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.SubCategory = "Combat"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 16

SWEP.PrepareTime = 1.5
SWEP.Duration = 3
SWEP.Cooldown = 6
SWEP.ManaCost = 16

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self:GetNextPrimaryFire() > CurTime() then return end

    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end

    local center = ply:GetPos() + ply:GetForward() * 120 + Vector(0,0,20)
    local snowPos = ply:GetPos() + ply:GetForward() * 120
    ply:EmitSound("weapons/snd_snowgrave.ogg", 150, 110)

    ply:SetMoveType(MOVETYPE_NONE)
    ApplyBookEffect(ply, "snowgr", "Preparing Snowgrave...", 1.5, Color(100,100,255,255))
    
    timer.Simple(1.5, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "snowgr")
        end
    end)

    timer.Simple(self.PrepareTime, function()
        if not IsValid(ply) then return end
        if not ply:Alive() then return end
        ply:SetMoveType(MOVETYPE_WALK)

        local startTime = CurTime()
        local endTime = startTime + 3
        ApplyBookEffect(ply, "snowgra", "Snowgrave", 3, Color(55,55,255,255))

        timer.Simple(3, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "snowgra")
            end
        end)

        local function SnowgraveThink()
            if not IsValid(ply) then return end
            if CurTime() > endTime then return end

            if SERVER then
                net.Start("Snowgrave_FFX")
                    net.WriteVector(snowPos)
                net.Broadcast()
            end

            for _, ent in ipairs(ents.FindInSphere(center, 140)) do
                if ent == ply then continue end
                if not (ent:IsPlayer() or ent:IsNPC()) then continue end
                if not ent.TakeDamageInfo then continue end

                local dmg = DamageInfo()
                local powerTier = math.Clamp(tonumber(ply.LOTB_IceShockPowerTier) or 0, 0, 2)
                local damagePerTick = powerTier == 2 and 100 or (powerTier == 1 and 20 or 10)
                dmg:SetDamage(damagePerTick)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_DISSOLVE)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

                local hpBefore = ent:Health()

                ent:TakeDamageInfo(dmg)

                if hpBefore > 0 and ent:Health() <= 0 then
                    CreateSnowgraveStatue(ent, ply)
                end
            end

            timer.Simple(0.05, SnowgraveThink)
        end

        SnowgraveThink()
    end)
end

function CreateSnowgraveStatue(victim, owner)
    if not IsValid(victim) then return end

    local ent = ents.Create("snowgrave_statue")
    if not IsValid(ent) then return end

    ent:SetPos(victim:GetPos() + Vector(0,0,50))
    ent:SetAngles(victim:GetAngles())
    ent:SetOwner(owner)
    
    timer.Simple(3, function()
        if IsValid(ent) then
            ent:Spawn()
        end
    end)
end

if CLIENT then
    net.Receive("Snowgrave_FFX", function()
        local pos = net.ReadVector()

        -- 1. Подсветка зоны каста
        local dlight = DynamicLight(0)
        if dlight then
            dlight.pos = pos
            dlight.r = 120
            dlight.g = 220
            dlight.b = 255
            dlight.brightness = 5
            dlight.Size = 350
            dlight.Decay = 2000
            dlight.DieTime = CurTime() + 0.15
        end

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        -- 2. Изначальный плотный ствол снегопада (32 непрозрачные снежинки за каждый импульс)
        for i = 1, 32 do
            local spawnHeight = 200
            local spawnPos = pos + Vector(math.Rand(-80, 80), math.Rand(-80, 80), spawnHeight)

            local particle = emitter:Add("particle/particle_smokegrenade", spawnPos)
            if particle then
                particle:SetVelocity(Vector(math.Rand(-33, 33), math.Rand(-33, 33), -math.Rand(1500, 2001)))
                particle:SetDieTime(1.5)
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(255)
                particle:SetStartSize(15)
                particle:SetEndSize(15)
                particle:SetRoll(math.Rand(0, 360))
                particle:SetRollDelta(math.Rand(-2, 2))
                particle:SetColor(203, 255, 255)
                particle:SetLighting(false)
            end
        end

        -- 3. Дополнительные светящиеся ледяные кристаллы
        for i = 1, 10 do
            local spawnHeight = math.Rand(180, 250)
            local spawnPos = pos + Vector(math.Rand(-90, 90), math.Rand(-90, 90), spawnHeight)

            local p = emitter:Add("effects/select_dot", spawnPos)
            if p then
                p:SetVelocity(Vector(math.Rand(-50, 50), math.Rand(-50, 50), -math.Rand(1200, 1800)))
                p:SetDieTime(0.25)
                p:SetStartAlpha(255)
                p:SetEndAlpha(100)
                p:SetStartSize(math.Rand(6, 12))
                p:SetEndSize(2)
                p:SetColor(220, 250, 255)
            end
        end

        -- 4. Расползающийся по земле морозный туман
        for i = 1, 6 do
            local fogPos = pos + Vector(math.Rand(-80, 80), math.Rand(-80, 80), math.Rand(0, 30))
            local p = emitter:Add("particle/particle_smokegrenade", fogPos)
            if p then
                p:SetVelocity(Vector(math.Rand(-120, 120), math.Rand(-120, 120), math.Rand(10, 50)))
                p:SetDieTime(math.Rand(0.4, 0.7))
                p:SetStartAlpha(160)
                p:SetEndAlpha(0)
                p:SetStartSize(40)
                p:SetEndSize(math.Rand(120, 170))
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-100, 100))
                p:SetColor(160, 225, 255)
                p:SetLighting(false)
            end
        end

        -- 5. Искры при ударе снега о землю
        for i = 1, 6 do
            local sparkPos = pos + Vector(math.Rand(-70, 70), math.Rand(-70, 70), 10)
            local p = emitter:Add("effects/spark", sparkPos)
            if p then
                p:SetVelocity(VectorRand() * 160 + Vector(0, 0, math.Rand(60, 160)))
                p:SetDieTime(math.Rand(0.15, 0.35))
                p:SetStartAlpha(255)
                p:SetEndAlpha(0)
                p:SetStartLength(math.Rand(10, 25))
                p:SetEndLength(0)
                p:SetStartSize(3)
                p:SetEndSize(0)
                p:SetColor(180, 235, 255)
            end
        end

        emitter:Finish()
    end)
end