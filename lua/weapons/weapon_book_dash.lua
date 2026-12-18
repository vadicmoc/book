if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
	util.AddNetworkString("BookDashEffectSync")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0, 0, 0), angle = Angle(90, 0, 0), size = Vector(0.05, 0.04, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.562, 1.006, -0.851), angle = Angle(-72.453, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.398, 1.422, 1.087), angle = Angle(-138.11301, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.507, 1.311, 0.045), angle = Angle(-97.358, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.664, -1.203, 0.148), angle = Angle(-72.453, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551++++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.818, -1.325, 1.003), angle = Angle(-45.283, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+++++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(0.675, -1.013, -0.873), angle = Angle(-99.623, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0, 0, 0), angle = Angle(90, 0, 0), size = Vector(0.05, 0.04, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.562, 1.006, -0.851), angle = Angle(-72.453, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.398, 1.422, 1.087), angle = Angle(-138.11301, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.507, 1.311, 0.045), angle = Angle(-97.358, 90, 90), size = Vector(0.03, 0.03, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.664, -1.203, 0.148), angle = Angle(-72.453, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551++++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.818, -1.325, 1.003), angle = Angle(-45.283, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551+++++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(0.675, -1.013, -0.873), angle = Angle(-99.623, 90, 90), size = Vector(0.03, -0.03, -0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Dash Momentum"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Activate to start generating dash charges for 40 seconds. Double-shift in specified direction to dash."
SWEP.SubCategory = "Agility"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6
SWEP.Duration = 40
SWEP.Cooldown = 1
SWEP.DashSpeed = 500
SWEP.MaxDashCharges = 4
SWEP.DashChargeTime = 4 

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self:GetNextPrimaryFire() > CurTime() then return end
    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            ply:EmitSound("buttons/button10.wav", 75, 100)
            return
        end
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end

    ply.BookDashEffect = ply.BookDashEffect or {}
    local effect = ply.BookDashEffect
    effect.Active = true
    effect.EndTime = CurTime() + self.Duration
    effect.Charges = effect.Charges or self.MaxDashCharges
    effect.NextCharge = effect.NextCharge or CurTime() + self.DashChargeTime
    ApplyBookEffect(ply, "dashbuff", "Dash", self.Duration, Color(0, 225, 225))
	    ply:EmitSound("friends/friend_online.wav", 75, 120)

    local timerName = "BookDash_" .. ply:SteamID64()
    local maxCharges = self.MaxDashCharges
    local chargeTime = self.DashChargeTime

    if not timer.Exists(timerName) then
        timer.Create(timerName, 0.1, 0, function()
            if not IsValid(ply) then timer.Remove(timerName) return end
            local eff = ply.BookDashEffect
            if not eff or not eff.Active then timer.Remove(timerName) return end
            if CurTime() >= eff.EndTime then
                eff.Active = false
                ply.BookDashEffect = nil
                RemoveBookEffect(ply, "dashbuff")
                timer.Remove(timerName)
                ply:EmitSound("physics/surfaces/wood_impact_bullet1.wav", 75, 120)
                if SERVER then
                    net.Start("BookDashEffectSync")
                    net.WriteEntity(ply)
                    net.WriteBool(false)
                    net.Send(ply)
                end
                return
            end

            eff.Charges = eff.Charges or 0
            eff.NextCharge = eff.NextCharge or (CurTime() + chargeTime)
            if eff.Charges < maxCharges and CurTime() >= eff.NextCharge then
                eff.Charges = math.min(maxCharges, eff.Charges + 1)
                eff.NextCharge = CurTime() + chargeTime
            end

            if SERVER then
                net.Start("BookDashEffectSync")
                    net.WriteEntity(ply)
                    net.WriteBool(eff.Active)
                    net.WriteFloat(eff.EndTime)
                    net.WriteInt(eff.Charges, 8)
                    net.WriteFloat(eff.NextCharge)
                net.Send(ply)
            end
        end)
    end
end

hook.Add("KeyPress", "BookDash_KeyPress", function(ply, key)
    if not IsValid(ply) then return end
    if not ply.BookDashEffect or not ply.BookDashEffect.Active then return end
    local eff = ply.BookDashEffect
    if key ~= IN_SPEED then return end

    ply._LastShift = ply._LastShift or 0
    ply._CanDash = ply._CanDash == nil and true or ply._CanDash

    if CurTime() - ply._LastShift <= 0.25 and eff.Charges > 0 and ply._CanDash then
        eff.Charges = eff.Charges - 1
        ply._CanDash = false

        local moveDir = Vector(0,0,0)
        local ang = ply:EyeAngles()
        local forward = ang:Forward()
        local right = ang:Right()
        if ply:KeyDown(IN_FORWARD) then moveDir = moveDir + forward end
        if ply:KeyDown(IN_BACK) then moveDir = moveDir - forward end
        if ply:KeyDown(IN_MOVELEFT) then moveDir = moveDir - right end
        if ply:KeyDown(IN_MOVERIGHT) then moveDir = moveDir + right end
        if moveDir:Length() == 0 then moveDir = forward else moveDir:Normalize() end

        local dashVel = moveDir * 1000 + Vector(0,0,15)
        ply:SetVelocity(Vector(0,0,0))
        ply:SetLocalVelocity(dashVel)
        ply:EmitSound("player/footsteps/chainlink2.wav", 100, 80)

        timer.Simple(0.5, function()
            if IsValid(ply) then ply._CanDash = true end
			ply:SetVelocity(-ply:GetVelocity())
        end)
    end

    ply._LastShift = CurTime()
end)

if CLIENT then
    local PlayerEffects = {}

    net.Receive("BookDashEffectSync", function()
        local ply = net.ReadEntity()
        if not IsValid(ply) then return end
        PlayerEffects[ply] = PlayerEffects[ply] or {}
        local eff = PlayerEffects[ply]

        eff.Active = net.ReadBool()
        eff.EndTime = net.ReadFloat()
        eff.Charges = net.ReadInt(8)
        eff.NextCharge = net.ReadFloat()
    end)

    hook.Add("HUDPaint", "BookDashHUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local eff = PlayerEffects[ply]
        if not eff or not eff.Active then return end

        local x = 1690
        local y = ScrH() * 0.81
        local w = 200
        local h = 24

        draw.RoundedBox(6, x, y, w, h, Color(30, 30, 30, 180))

        local frac = 1
        if eff.Charges < 4 and eff.NextCharge then
            local chargeTime = 4
            frac = math.Clamp((CurTime() - (eff.NextCharge - chargeTime)) / chargeTime, 0, 1)
        end

        draw.RoundedBox(6, x+2, y+2, (w-4)*frac, h-4, Color(0, 225, 225, 255))
        draw.SimpleText("Dash Charges: " .. (eff.Charges or 0) .. " / 4",
            "DermaDefaultBold", x + w/2, y + h/2, color_white,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end)
end