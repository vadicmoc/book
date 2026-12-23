AddCSLuaFile()


SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.612, -0.159, 0.631), angle = Angle(-180, -4.528, -0.043), size = Vector(0.075, 0.02, 0.05), color = Color(255, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.114, 0.602, 0.515), angle = Angle(-178.207, -4.528, -180), size = Vector(-0.076, 0.021, 0.051), color = Color(255, 255, 255, 106), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name666+++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.595, -0.213, 0.811), angle = Angle(-180, -4.528, -0.043), size = Vector(0.076, 0.021, 0.051), color = Color(255, 255, 255, 125), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name666++++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.061, 0.57, 0.468), angle = Angle(-178.207, -4.528, -180), size = Vector(-0.075, 0.02, 0.05), color = Color(255, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.612, -0.159, 0.631), angle = Angle(-180, -4.528, -0.043), size = Vector(0.075, 0.02, 0.05), color = Color(255, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.114, 0.602, 0.515), angle = Angle(-178.207, -4.528, -180), size = Vector(-0.076, 0.021, 0.051), color = Color(255, 255, 255, 106), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name666+++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.595, -0.213, 0.811), angle = Angle(-180, -4.528, -0.043), size = Vector(0.076, 0.021, 0.051), color = Color(255, 255, 255, 125), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name666++++++"] = { type = "Model", model = "models/props_phx/construct/metal_plate1_tri.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.061, 0.57, 0.468), angle = Angle(-178.207, -4.528, -180), size = Vector(-0.075, 0.02, 0.05), color = Color(255, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}












SWEP.Base = "weapon_book_base"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
SWEP.PrintName = "Book of Lightning Storm"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Creates a lightning storm that shocks enemies. Right click will shock the owner with 25 points of shock damage, making them faster, stackable."
SWEP.Author = "D1sp3raT"

SWEP.Primary.DefaultClip = 8
SWEP.ManaCost = 8
SWEP.HealthCost = 0
SWEP.PrimaryCooldown = 5


function SWEP:Initialize()
    self.NextPrimaryUse = 0
    if CLIENT then
        self.VElements = table.FullCopy(self.VElements)
        self.WElements = table.FullCopy(self.WElements)
        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)

        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)

        if IsValid(self:GetOwner()) and not self.Owner:IsNPC() then
            local vm = self:GetOwner():GetViewModel()
            if IsValid(vm) then
                self:ResetBonePositions(vm)
                if self.ShowViewModel == nil or self.ShowViewModel then
                    vm:SetColor(Color(255, 255, 255, 255))
                else
                    vm:SetColor(Color(255, 255, 255, 1))
                    vm:SetMaterial("debug/debugtranslucentvertexcolor")
                end
            end
        end
    end
end

function SWEP:Think()
    if CLIENT then return end
    
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:KeyPressed(IN_ATTACK) and 
       ply:GetAmmoCount("book_mana") >= self.ManaCost and 
       CurTime() >= (self.NextPrimaryUse or 0) then
        self:LightningStormAttack()
        self.NextPrimaryUse = CurTime() + self.PrimaryCooldown
    end
    

    if ply:KeyPressed(IN_ATTACK2) and ply:GetAmmoCount("book_mana") >= 3 then
        self:SelfLightningBolt(ply)
    end
	end
	if GetConVar("lotb_mana_system"):GetBool() == false then
	    if ply:KeyPressed(IN_ATTACK)  and 
       CurTime() >= (self.NextPrimaryUse or 0) then
        self:LightningStormAttack()
        self.NextPrimaryUse = CurTime() + self.PrimaryCooldown
    end
    

    if ply:KeyPressed(IN_ATTACK2) then
        self:SelfLightningBolt(ply)
    end
	
	end
end

function SWEP:SelfLightningBolt(ply)
    if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(4, "book_mana")
end
    local pos = ply:GetPos()
    local hitPos = pos + Vector(0, 0, 30)
    local skyPos = pos + Vector(0, 0, 800)

    local effectdata = EffectData()
    effectdata:SetStart(skyPos)
    effectdata:SetOrigin(hitPos)
    util.Effect("ToolTracer", effectdata)

    local sparkdata = EffectData()
    sparkdata:SetOrigin(hitPos)
    util.Effect("ManhackSparks", sparkdata)

    ply:EmitSound("ambient/energy/zap7.wav", 100, 140)

    local dmginfo = DamageInfo()
    dmginfo:SetDamage(25)
    dmginfo:SetAttacker(ply)
    dmginfo:SetInflictor(self)
    dmginfo:SetDamageType(DMG_SHOCK)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end
    ply:TakeDamageInfo(dmginfo)

    ply.LightningSpeedStacks = (ply.LightningSpeedStacks or 0) + 1
    local stacks = ply.LightningSpeedStacks

    local bonus = stacks * 500
    if SERVER then
        if EQUIPMENT and EQUIPMENT.SetExternalSpeedBonus then
            EQUIPMENT.SetExternalSpeedBonus(ply, "book_lightning_storm", bonus)
        else
            ply:SetWalkSpeed(200 + bonus)
            ply:SetRunSpeed(400 + bonus)
        end
    end


    local effectID = "lightning_speed_stack_" .. CurTime() .. "_" .. math.random(1, 9999)

    ApplyBookEffect(
        ply,
        effectID,
        "Lightning Speed! +" .. stacks,
        5,
        Color(255, 64, 64)
    )


    timer.Simple(5, function()
        if not IsValid(ply) then return end

        RemoveBookEffect(ply, effectID)

        ply.LightningSpeedStacks = math.max((ply.LightningSpeedStacks or 1) - 1, 0)

        local s = ply.LightningSpeedStacks
        local newBonus = s * 500

        if SERVER then
            if EQUIPMENT and EQUIPMENT.SetExternalSpeedBonus then
                if s > 0 then
                    EQUIPMENT.SetExternalSpeedBonus(ply, "book_lightning_storm", newBonus)
                else
                    EQUIPMENT.SetExternalSpeedBonus(ply, "book_lightning_storm", nil)
                end
            else
                ply:SetWalkSpeed(200 + newBonus)
                ply:SetRunSpeed(400 + newBonus)
            end
        end
    end)
end
function SWEP:LightningStormAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount("book_mana") < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, "book_mana")
end
    local origin = ply:GetPos()
    local numStrikes = 50
    local strikeRadius = 250

    ply:EmitSound("ambient/levels/labs/electric_explosion"..math.random(1,5)..".wav", 75, 100)
    ApplyBookEffect(ply, "lightning_storm", "Lightning Storm", 5, Color(255, 255, 64))

    for i = 1, numStrikes do
        timer.Simple((i-1)*0.12, function()
            if not IsValid(ply) then return end
            
            local angle = math.Rand(0, math.pi * 2)
            local dist = math.Rand(50, strikeRadius)
            local strikePos = origin + Vector(math.cos(angle), math.sin(angle), 0) * dist

            local tr = util.TraceLine({
                start = strikePos + Vector(0,0,800),
                endpos = strikePos + Vector(0,0,-500),
                filter = ply
            })
            local hitPos = tr.HitPos or strikePos


            local effectdata = EffectData()
            effectdata:SetStart(hitPos + Vector(0,0,600))
            effectdata:SetOrigin(hitPos)
            util.Effect("ToolTracer", effectdata)
            

            local sparkdata = EffectData()
            sparkdata:SetOrigin(hitPos)
            util.Effect("ManhackSparks", sparkdata)
            
            sound.Play("ambient/energy/zap"..math.random(5,9)..".wav", hitPos, 75, 120)
            

            for _, ent in ipairs(ents.FindInSphere(hitPos, 125)) do
                if IsValid(ent) and ent ~= ply and (ent:IsPlayer() or ent:IsNPC()) then
                    local dmginfo = DamageInfo()
                    dmginfo:SetDamage(math.random(8, 16))
                    dmginfo:SetAttacker(ply)
                    dmginfo:SetInflictor(self)
                    dmginfo:SetDamageType(DMG_SHOCK)
                    if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end
                    ent:TakeDamageInfo(dmginfo)
                    ent:EmitSound("npc/assassin/ball_zap1.wav", 70, 120)
                end
            end
        end)
    end

    timer.Simple(5, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "lightning_storm")
        end
    end)
end

function SWEP:PrimaryAttack()
end

function SWEP:SecondaryAttack()
end

