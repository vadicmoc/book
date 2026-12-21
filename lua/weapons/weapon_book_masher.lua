if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Gravity Masher"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-26.587, -10.06, -30), angle = Angle(19.401, 12.934, -10.778) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(1.437, 0, 0), angle = Angle(17.246, 19.401, -15.09) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-6.108, -14.012, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(9.701, 5.749, 0.359), angle = Angle(-8.623, 17.246, 75.449) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, -8.623, -10.778) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(5.29, 10.732, -3.46)
SWEP.IronSightsAng = Vector(6.829, -37.073, 80)

SWEP.VElements = {
	["element_name111"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Finger1", rel = "", pos = Vector(0.365, 1.173, -2.543), angle = Angle(174.34, -15.849, 0), size = Vector(0.2, 0.2, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalfloor_2-3", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_junk/PropaneCanister001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name111", pos = Vector(0, 0, 10.056), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(136, 136, 136, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1111", pos = Vector(0, 0, 5), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(-1.781, 2.33, -1.632), angle = Angle(0, -135, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(1.834, -2.138, -1.529), angle = Angle(0, 45, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/props_combine/combine_fence01a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name111", pos = Vector(0.476, -0.673, -1.931), angle = Angle(0, 135, 0), size = Vector(0.1, 0.05, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/props_combine/combine_fence01a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name111", pos = Vector(-0.276, 0.109, -1.983), angle = Angle(0, -45, 0), size = Vector(0.1, 0.05, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/props_combine/breentp_rings.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(0, 0, 2.191), angle = Angle(180, 0, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(3.455, 3.085, -0.082), angle = Angle(0, 45, 90), size = Vector(0.2, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	["element_name111111111+"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(-3.27, -3.349, 0.135), angle = Angle(0, -135, 90), size = Vector(0.2, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	["element_name111111111++"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(3.455, 3.085, -0.082), angle = Angle(0, 45, 90), size = Vector(0.21, 0.21, 0.11), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/portalball001_sheet", skin = 0, bodygroup = {} },
	["element_name111111111+++"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11111", pos = Vector(-3.27, -3.349, 0.135), angle = Angle(0, -135, 90), size = Vector(0.21, 0.21, 0.11), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/portalball001_sheet", skin = 0, bodygroup = {} },
	["element_name1111111111"] = { type = "Model", model = "models/props_combine/combinebutton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1111", pos = Vector(-1.647, 1.518, 0.029), angle = Angle(0, -126.792, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name111", pos = Vector(0, 0, -4.5), angle = Angle(0, 13.585, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1111", pos = Vector(0, 0, -3), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111+"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1111", pos = Vector(0, 0, 3), angle = Angle(0, 0, 180), size = Vector(0.2, 0.2, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name111"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.407, 0.377, -7.112), angle = Angle(174.34, -70.189, 0), size = Vector(0.2, 0.2, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalfloor_2-3", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_junk/PropaneCanister001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0, 0, 10.056), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(136, 136, 136, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(0, 0, 5), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-1.781, 2.33, -1.632), angle = Angle(0, -135, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(1.834, -2.138, -1.529), angle = Angle(0, 45, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/props_combine/combine_fence01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0.476, -0.673, -1.931), angle = Angle(0, 135, 0), size = Vector(0.1, 0.05, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/props_combine/combine_fence01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(-0.276, 0.109, -1.983), angle = Angle(0, -45, 0), size = Vector(0.1, 0.05, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/props_combine/breentp_rings.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(0, 0, 2.191), angle = Angle(180, 0, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(3.455, 3.085, -0.082), angle = Angle(0, 45, 90), size = Vector(0.2, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	["element_name111111111+"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-3.27, -3.349, 0.135), angle = Angle(0, -135, 90), size = Vector(0.2, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	["element_name111111111++"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(3.455, 3.085, -0.082), angle = Angle(0, 45, 90), size = Vector(0.21, 0.21, 0.11), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/portalball001_sheet", skin = 0, bodygroup = {} },
	["element_name111111111+++"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-3.27, -3.349, 0.135), angle = Angle(0, -135, 90), size = Vector(0.21, 0.21, 0.11), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/portalball001_sheet", skin = 0, bodygroup = {} },
	["element_name1111111111"] = { type = "Model", model = "models/props_combine/combinebutton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-1.647, 1.518, 0.029), angle = Angle(0, -126.792, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0, 0, -4.5), angle = Angle(0, 13.585, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(0, 0, -3), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111+"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(0, 0, 3), angle = Angle(0, 0, 180), size = Vector(0.2, 0.2, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}









SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = true
SWEP.Primary.Delay = 1.7
--SWEP.Primary.Damage = 40

SWEP.HitRange        = 125
SWEP.AoERadius       = 250
SWEP.AoEDamage       = 20
SWEP.DirectHitBonus  = 25
SWEP.PushForce       = 200
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.Purpose      = "Forgotten technology that was used to explore giant caves where the Banished were first found. Perfect for quick movement and hordes of enemies."

SWEP.Instructions = "LMB - Attack and Pull Away, RBM - Attack and Pull In, R - Mess with Buttons"
 

SWEP.PullMultiplier    = 3.5   
SWEP.PullTicks         = 4     
SWEP.PullInterval      = 0.05  
SWEP.PullInnerBoost    = 1.6  



function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local ct = CurTime()
    self:SetNextPrimaryFire(ct + self.Primary.Delay)
    self:SetNextSecondaryFire(ct + self.Primary.Delay - 0.9)

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 25)
							                        ply:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))

    if SERVER then
        self:DoHammerSmash(false) 
    end
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end



function SWEP:DoHammerSmash(pull)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local tr = util.TraceLine({
        start  = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * self.HitRange,
        filter = ply,
        mask   = MASK_SHOT
    })

    if not tr.Hit then return end

    local hitPos = tr.HitPos

    local effect = EffectData()
    effect:SetOrigin(hitPos)
    effect:SetScale(5)
    effect:SetMagnitude(5)
    effect:SetRadius(self.AoERadius)
    util.Effect("cball_explode", effect, true, true)

    sound.Play("weapons/physcannon/energy_sing_explosion2.wav", hitPos, 100, pull and 70 or 50)

    for _, ent in ipairs(ents.FindInSphere(hitPos, self.AoERadius)) do
        if not IsValid(ent) then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local dir
        if pull then
            dir = (hitPos - ent:WorldSpaceCenter())
        else
            dir = (ent:WorldSpaceCenter() - hitPos)
        end

        local dist = math.max(dir:Length(), 1)
        dir:Normalize()

        local forceScale = 1 - (dist / self.AoERadius)
        if forceScale <= 0 then continue end

        local dmgDir = dir * (self.PushForce * forceScale)

        -- Тяга / отбрасывание — только для физических
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            if pull then
                local id = "HammerPull_" .. ent:EntIndex()
                timer.Remove(id)
                for i = 1, self.PullTicks do
                    timer.Simple(i * self.PullInterval, function()
                        if not IsValid(ent) then return end
                        local pullDir = (hitPos - ent:WorldSpaceCenter())
                        local d = math.max(pullDir:Length(), 1)
                        pullDir:Normalize()
                        local scale = math.Clamp(1 - (d / self.AoERadius), 0, 1) ^ self.PullInnerBoost
                        ent:SetVelocity(pullDir * self.PushForce * scale * self.PullMultiplier)
                    end)
                end
            else
                local force = dir * (self.PushForce * forceScale)
                force.z = force.z + 250
                ent:SetVelocity(force)
            end
        end

        if ent ~= ply then
            local dmg = DamageInfo()
            dmg:SetDamage(self.AoEDamage * forceScale)
            dmg:SetDamageType(DMG_DISSOLVE)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageForce(dmgDir * 5)
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))
            end
        end
    end

    -- Прямой бонус за попадание в цель
    local hitEnt = tr.Entity
    if IsValid(hitEnt) and hitEnt ~= ply and self:IsDamageableEntity(hitEnt) then
        local dir
        if pull then
            dir = (hitPos - hitEnt:WorldSpaceCenter())
        else
            dir = (hitEnt:WorldSpaceCenter() - hitPos)
        end
        dir:Normalize()

        local bonus = DamageInfo()
        bonus:SetDamage(self.DirectHitBonus)
        bonus:SetDamageType(DMG_DISSOLVE)
        if LOTB_SetDamageType then LOTB_SetDamageType(bonus, LOTB_DAMAGE_TYPES.MAGICAL) end
        bonus:SetAttacker(ply)
        bonus:SetInflictor(self)
        bonus:SetDamageForce(dir * self.PushForce * 3)
        bonus:SetDamagePosition(hitEnt:WorldSpaceCenter())

        hitEnt:TakeDamageInfo(bonus)

        if hitEnt:IsPlayer() then
            hitEnt:ViewPunch(Angle(math.Rand(-44,44), math.Rand(-44,44), math.Rand(-44,44)))
        end

        sound.Play(
            "ambient/materials/clang1.wav",
            hitEnt:WorldSpaceCenter(),
            100,
            pull and 80 or 60
        )
    end

    -- Самоотбрасывание игрока
    local selfDir = (pull and (hitPos - ply:WorldSpaceCenter()))
                 or (ply:WorldSpaceCenter() - hitPos)
    selfDir:Normalize()

    local selfForce = selfDir * self.PushForce * (pull and 3 or 1)
    selfForce.z = selfForce.z + (pull and 50 or 350)
    ply:SetVelocity(selfForce)
end
function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local ct = CurTime()
    self:SetNextPrimaryFire(ct + self.Primary.Delay - 0.9)
    self:SetNextSecondaryFire(ct + self.Primary.Delay - 0.1)

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 35)
							                        ply:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))

    if SERVER then
        self:DoHammerSmash(true) 
    end
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end


function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
	local ply = self:GetOwner()
    ply:EmitSound("items/suitchargeok1.wav", 100, 55)
							                        ply:ViewPunch(Angle(math.Rand(-1,1), math.Rand(-1,1), math.Rand(-1,1)))

end




