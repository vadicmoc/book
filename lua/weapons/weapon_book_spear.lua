if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Seraphim' Divine Spear"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"


SWEP.HoldType = "crossbow"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, -2.156, -6.108), angle = Angle(10.778, -28.024, -4.311) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(12.216, 7.186, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(1.078, 0, 0.359), angle = Angle(0, -101.317, 137.964) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-2.874, 1.796, 0), angle = Angle(0, -2.156, -21.557) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.49, 10.732, -4.54)
SWEP.IronSightsAng = Vector(6.829, -37.073, 80)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/harpoon002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.477, 1.032, -2.452), angle = Angle(-63.396, -11.321, -2.264), size = Vector(1.19, 0.8, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(20, 0, 0), angle = Angle(90, 0, 0), size = Vector(0.3, 0.3, 2), color = Color(255, 233, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(45, 0, 0), angle = Angle(-90, 0, 0), size = Vector(0.1, 0.1, 0.5), color = Color(255, 233, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(45, 0, 0), angle = Angle(-90, 0, 0), size = Vector(0.11, 0.11, 0.51), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "Models/effects/comball_sphere", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-28.66, 1.548, -0.277), angle = Angle(-79.76, 0, -6.467)},
	["element_name111111"] = { type = "Model", model = "models/effects/intro_vortshield.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(73, 0, 0), angle = Angle(0, 180, 0), size = Vector(1.5, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/harpoon002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(9.67, 0.476, -1.043), angle = Angle(-4.528, 9.057, 83.774), size = Vector(1.19, 1.3, 1.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(35, 0, 0), angle = Angle(90, 0, 0), size = Vector(0.5, 0.5, 2), color = Color(255, 233, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-30, 0, 0), angle = Angle(90, 180, 0), size = Vector(1, 1, 1), color = Color(255, 233, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(45, 0, 0), angle = Angle(-90, 0, 0), size = Vector(0.1, 0.1, 0.5), color = Color(255, 233, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(45, 0, 0), angle = Angle(-90, 0, 0), size = Vector(0.11, 0.11, 0.51), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "Models/effects/comball_sphere", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-31, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-28.66, 1.548, -0.277), angle = Angle(-79.76, 0, -6.467)},
	["element_name111111"] = { type = "Model", model = "models/effects/intro_vortshield.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(73, 0, 0), angle = Angle(0, 180, 0), size = Vector(1.5, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}











SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false
SWEP.Primary.Delay = 1.3
SWEP.LMB_BaseDamage = 17
SWEP.LMB_Range = 130

SWEP.RMB_Cooldown = 4
SWEP.RMB_ComboWindow = 2
SWEP.RMB_LowGravTime = 2
SWEP.RMB_LaunchUp = 620
SWEP.RMB_DashForce = 1500

SWEP.PostDash_DR = 0.65
SWEP.PostDash_LMBRangeMul = 1.1
SWEP.PostDash_Time = 3
SWEP.Purpose      = "Holy Spear that once belonged to infamous inquisitor that executed many Banished Heretics. Impale's damage depends on your current move speed. Secondary attack launched you into air - press it again to dash into direction you are looking and launch a bunch of holy blades. Reload causes holy blast in the point you are looking with a 0.5 seconds delay. Holy blast deals 10 damage, freezes enemies for 1 seconds and grants you Seraphim's Blessing that heals you for 5 seconds. Blessing is granted only if you stand in blast's AoE."

SWEP.Instructions = "LMB - Impale, RBM - Seraphim's Grace/Dash, R - Seraphim's Wrath"

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if self.IsRMBActive then return end 

    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local speed = ply:GetVelocity():Length()
    local speedMul = math.max(speed / 350, 1)

    local range = self.LMB_Range
    if self.PostDashBuff then
        range = range * self.PostDash_LMBRangeMul
    end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 100)
					                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

    if SERVER then
        self:DoSpearHit(self.LMB_BaseDamage * speedMul, range)
    end
	
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:DoSpearHit(dmg, range)
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local dir = ply:GetAimVector()
    local endPos = startPos + dir * range

    local width = 25

    local mins = Vector(
        math.min(startPos.x, endPos.x) - width,
        math.min(startPos.y, endPos.y) - width,
        math.min(startPos.z, endPos.z) - width
    )
    local maxs = Vector(
        math.max(startPos.x, endPos.x) + width,
        math.max(startPos.y, endPos.y) + width,
        math.max(startPos.z, endPos.z) + width
    )

    ply:LagCompensation(true)

    local hitSomething = false

    for _, ent in ipairs(ents.FindInBox(mins, maxs)) do
        if not IsValid(ent) or ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local toEnt = (ent:WorldSpaceCenter() - startPos):GetNormalized()
        if toEnt:Dot(dir) < 0.9 then continue end

        -- Проверка стены между игроком и целью
        local tr = util.TraceLine({
            start  = startPos,
            endpos = ent:WorldSpaceCenter(),
            filter = ply,
            mask   = MASK_SOLID_BRUSHONLY,
        })
        if tr.Hit and tr.Entity ~= ent and tr.Fraction < 0.95 then continue end

        local dmginfo = DamageInfo()
        dmginfo:SetDamage(dmg)
        dmginfo:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmginfo:SetAttacker(ply)
        dmginfo:SetInflictor(self)
        dmginfo:SetDamageForce(dir * dmg * 50)
        dmginfo:SetDamagePosition(ent:WorldSpaceCenter())
        ent:TakeDamageInfo(dmginfo)

        -- Эффекты
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 8 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-22, 22),
                    math.Rand(-22, 22),
                    math.Rand(-22, 22)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter())
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 100, 80)

        hitSomething = true
    end

    ply:LagCompensation(false)

    if hitSomething then
        ply:EmitSound("weapons/knife/knife_hit1.wav", 100, 80)
    end
end

SWEP.RMB_KnifeDistance = 350
SWEP.RMB_KnifeCount = 12
SWEP.RMB_KnifeDamage = 5
SWEP.RMB_KnifeSpeed = 5500
SWEP.RMB_KnifeSpread = 0.04
SWEP.RMB_KnifeLifeTime = 2.5
function SWEP:SpawnWhiteKnives(pos, dir)
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    dir = dir:GetNormalized()

    for i = 1, self.RMB_KnifeCount do

        local knife = ents.Create("prop_physics")
        if not IsValid(knife) then continue end

        knife:SetModel("models/weapons/w_knife_t.mdl")

        local spread = VectorRand() * self.RMB_KnifeSpread
        local knifeDir = (dir + spread):GetNormalized()

        knife:SetPos(pos + knifeDir * 15)
        knife:SetAngles(knifeDir:Angle())
        knife:Spawn()
        knife:Activate()

        knife:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
        knife:SetRenderMode(RENDERMODE_TRANSCOLOR)
        knife:SetColor(Color(205, 255, 0, 255))
		        knife:SetMaterial("models/shiny")

        local phys = knife:GetPhysicsObject()

        if IsValid(phys) then
            phys:Wake()
            phys:SetMass(1)
          --  phys:SetMaterial("metal")
            phys:SetVelocity(knifeDir * self.RMB_KnifeSpeed)
            phys:AddAngleVelocity(VectorRand() * 100)
        end

        knife:SetOwner(ply)
        knife.RMBKnifeOwner = ply
        knife.RMBKnifeDamage = self.RMB_KnifeDamage
        knife.RMBKnifeHit = false
		knife:AddCallback("ShouldCollide", function(ent, other)
    if other == ply then
        return false
    end

    return true
end)
        knife:AddCallback("PhysicsCollide", function(ent, data)
            if not IsValid(ent) then return end
            if ent.RMBKnifeHit then return end

            local hitEnt = data.HitEntity

            if IsValid(hitEnt) and hitEnt ~= ply and self:IsDamageableEntity(hitEnt) then
                ent.RMBKnifeHit = true

                local dmg = DamageInfo()
                dmg:SetDamage(ent.RMBKnifeDamage or 12)
                dmg:SetDamageType(DMG_SLASH)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmg:SetAttacker(IsValid(ply) and ply or ent)
                dmg:SetInflictor(IsValid(self) and self or ent)
                dmg:SetDamageForce(data.OurVelocity or knifeDir * 500)
                dmg:SetDamagePosition(data.HitPos)
                hitEnt:TakeDamageInfo(dmg)

                -- Кровь для живых, искры для структур
                if hitEnt:IsPlayer() or hitEnt:IsNPC() or hitEnt:IsNextBot() then
                    local eff = EffectData()
                    eff:SetOrigin(data.HitPos)
                    eff:SetNormal(data.HitNormal)
                    eff:SetScale(8)
                    util.Effect("BloodImpact", eff, true, true)
                else
                    local eff = EffectData()
                    eff:SetOrigin(data.HitPos)
                    eff:SetNormal(data.HitNormal)
                    util.Effect("MetalSpark", eff, true, true)
                end

                hitEnt:EmitSound("weapons/knife/knife_hit1.wav", 80, 120)
                ent:Remove()
                return
            end

            if data.Speed > 80 then
                local eff = EffectData()
                eff:SetOrigin(data.HitPos)
                eff:SetNormal(data.HitNormal)
                eff:SetScale(3)
                util.Effect("MetalSpark", eff, true, true)
            end

            ent:Remove()
        end)
        timer.Simple(self.RMB_KnifeLifeTime, function()
            if IsValid(knife) then
                knife:Remove()
            end
        end)

    end
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
	
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if self.RMBStage == 2 and CurTime() > (self.RMBExpire or 0) then
    self:EndRMBCombo()
end
    if self.RMBStage == 2 then
        self:DoSecondRMB()
        return
    end

    if CurTime() < (self.NextRMB or 0) then return end

    self.RMBStage = 1
    self.IsRMBActive = true
    self.RMBExpire = CurTime() + self.RMB_ComboWindow

    self:SetNextSecondaryFire(CurTime() + 0.2)
self:SendWeaponAnim(ACT_VM_DRAW)
    if SERVER then
        ply:SetVelocity(Vector(0, 0, self.RMB_LaunchUp))
        ply:SetGravity(0.25)
    end

    ply:EmitSound("npc/strider/strider_skewer1.wav", 90, 180)
	ApplyBookEffect(ply,"grace","Seraphim's Grace",2,Color(200,200,0))
  timer.Create("LowGrav".. ply:SteamID64(),2,1,function()
        if IsValid(ply) then
            ply:SetGravity(1)
			RemoveBookEffect(ply,"grace")
			ApplyBookEffect(ply,"gracecd","Seraphim's Grace Cooldown",4.5,Color(100,100,0))
			timer.Simple(4.5,function()
							RemoveBookEffect(ply,"gracecd")

			end)
        end
    end)

    timer.Simple(self.RMB_ComboWindow, function()
        if IsValid(self) and self.RMBStage == 1 then
            self:EndRMBCombo()
        end
    end)

    self.RMBStage = 2
end

function SWEP:DoSecondRMB()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.RMBStage = 0
    self.IsRMBActive = false
    self.NextRMB = CurTime() + self.RMB_Cooldown

    ply:SetGravity(1)

    local dashStartPos = ply:GetPos()
    local dashDir = ply:GetAimVector()

    ply:SetVelocity(dashDir * self.RMB_DashForce)

    RemoveBookEffect(ply, "grace")

    ply:EmitSound("weapons/irifle/irifle_fire2.wav", 95, 200)
    ply:SetAnimation(PLAYER_ATTACK1)

    self.PostDashBuff = true
    ply.PostDashDR = true

    timer.Remove("LowGrav" .. ply:SteamID64())

    ApplyBookEffect(
        ply,
        "gracecd",
        "Seraphim's Grace Cooldown",
        4,
        Color(100, 100, 0)
    )

    timer.Simple(4, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "gracecd")
        end
    end)



    local knifeTimerName = "SeraphimKnives_" .. ply:EntIndex()

    timer.Create(knifeTimerName, 0.01, 0, function()

        if not IsValid(ply) or not IsValid(self) then
            timer.Remove(knifeTimerName)
            return
        end

        local currentPos = ply:GetPos()
        local travelledDistance = currentPos:Distance(dashStartPos)

        if travelledDistance >= self.RMB_KnifeDistance then

            self:SpawnWhiteKnives(
                ply:GetPos() + Vector(0, 0, 35),
                dashDir
            )

            timer.Remove(knifeTimerName)

        end

    end)

    timer.Simple(self.PostDash_Time, function()

        if IsValid(self) then
            self.PostDashBuff = false
        end

        if IsValid(ply) then
            ply.PostDashDR = false
        end

    end)

end

function SWEP:EndRMBCombo()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	RemoveBookEffect(ply,"grace")

    self.RMBStage = 0
    self.IsRMBActive = false
    self.NextRMB = CurTime() + self.RMB_Cooldown

    ply:SetGravity(1)
end

if SERVER then
    hook.Add("EntityTakeDamage", "Spear_PostDash_DR", function(ent, dmg)
        if not ent:IsPlayer() then return end
        if not ent.PostDashDR then return end

        dmg:SetDamage(dmg:GetDamage() * 0.35)
    end)
end

SWEP.Ult_Cooldown = 12
SWEP.Ult_Delay = 1
SWEP.Ult_Damage = 10
SWEP.Ult_Radius = 150
SWEP.Ult_FreezeTime = 1
SWEP.Ult_BeamHeight = 40000
SWEP.Ult_BeamWidth  = 350
SWEP.Ult_RegenAmount = 5
SWEP.Ult_RegenTime = 5

function SWEP:CreateVerticalBeam(pos)
    if not SERVER then return end

    local height = self.Ult_BeamHeight or 4000

    local startEnt = ents.Create("info_target")
    startEnt:SetPos(pos)
    startEnt:Spawn()

    local endEnt = ents.Create("info_target")
    endEnt:SetPos(pos + Vector(0, 0, height))
    endEnt:Spawn()

    local beam = ents.Create("env_beam")
    if not IsValid(beam) then return end

    beam:SetPos(pos)

    beam:SetKeyValue("texture", "trails/laser.vmt")
    beam:SetKeyValue("BoltWidth", "35")
    beam:SetKeyValue("life", "1")
    beam:SetKeyValue("rendercolor", "200 220 255")
    beam:SetKeyValue("renderamt", "255")
    beam:SetKeyValue("NoiseAmplitude", "0")
    beam:SetKeyValue("TextureScroll", "10")
    beam:SetKeyValue("TouchType", "0")

    beam:SetKeyValue("LightningStart", startEnt:GetName())
    beam:SetKeyValue("LightningEnd", endEnt:GetName())

    beam:Spawn()
    beam:Activate()

    beam:Fire("TurnOn", "", 0)
    beam:Fire("Kill", "", 0.6)

    startEnt:Fire("Kill", "", 0.6)
    endEnt:Fire("Kill", "", 0.6)

    local glow = ents.Create("env_sprite")
    if IsValid(glow) then
        glow:SetPos(pos + Vector(0, 0, 6))
        glow:SetKeyValue("model", "sprites/light_glow02_add.vmt")
        glow:SetKeyValue("scale", "3")
        glow:SetKeyValue("rendermode", "5")
        glow:SetKeyValue("rendercolor", "200 220 255")
        glow:SetKeyValue("renderamt", "255")
        glow:Spawn()
        glow:Fire("Kill", "", 1)
    end
end

function SWEP:FreezeEntity(ent, time)
    if not IsValid(ent) then return end

    if ent:IsPlayer() then
        ent:Freeze(true)
        timer.Simple(time, function()
            if IsValid(ent) then ent:Freeze(false) end
        end)
    elseif ent:IsNPC() then
        ent:SetCondition(67)
        ent:SetMoveType(MOVETYPE_NONE)
        timer.Simple(time, function()
            if IsValid(ent) then ent:SetMoveType(MOVETYPE_STEP) end
        end)
    end
    -- Турели/фонтаны/крипы просто получают урон, без «заморозки»
end
function SWEP:Reload() 
    if not IsFirstTimePredicted() then return end
    if CurTime() < (self.NextUlt or 0) then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.NextUlt = CurTime() + self.Ult_Cooldown

    local tr = ply:GetEyeTrace()
    local pos = tr.HitPos

    ply:EmitSound("ambient/energy/whiteflash.wav", 90, 150)
	        self:CreateVerticalBeam(pos)
		
	ApplyBookEffect(ply,"serwr","Seraphim's Wrath",1,Color(200,150,0,255))
	timer.Simple(12, function()
			RemoveBookEffect(ply,"serwrcd")

	end)
	timer.Simple(6, function()
			RemoveBookEffect(ply,"seraphimregen")

	end)
   timer.Simple(self.Ult_Delay, function()
    if not IsValid(self) or not IsValid(ply) then return end

    self:CreateVerticalBeam(pos)
    RemoveBookEffect(ply, "serwr")
    ApplyBookEffect(
        ply,
        "serwrcd",
        "Seraphim's Wrath Cooldown",
        11.5,
        Color(150,100,0,255)
    )

    sound.Play(
        "ambient/levels/labs/electric_explosion5.wav",
        pos,
        100,
        100
    )

    if not SERVER then return end

    if ply:GetPos():Distance(pos) <= self.Ult_Radius then

        ApplyBookEffect(
            ply,
            "seraphimregen",
            "Seraphim's Blessing",
            self.Ult_RegenTime,
            Color(100, 255, 100, 255)
        )

        local regenTimer = "SeraphimRegen_" .. ply:EntIndex()

        timer.Remove(regenTimer)

        timer.Create(
            regenTimer,
            1,
            self.Ult_RegenTime,
            function()

                if not IsValid(ply) then
                    timer.Remove(regenTimer)
                    return
                end

                if ply:Health() <= 0 then
                    timer.Remove(regenTimer)
                    return
                end

                ply:SetHealth(math.min(
                    ply:Health() + self.Ult_RegenAmount,
                    ply:GetMaxHealth()
                ))

            end
        )
    end

    for _, ent in ipairs(ents.FindInSphere(pos, self.Ult_Radius)) do
        if not IsValid(ent) or ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(self.Ult_Damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SHOCK)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        ent:TakeDamageInfo(dmg)

        self:FreezeEntity(ent, self.Ult_FreezeTime)
    end

end)
end


SWEP.SpeedRef = 350
