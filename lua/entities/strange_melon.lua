AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Infused Manamelon"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Other"

ENT.Model = "models/props_junk/watermelon01.mdl"
ENT.ManaPerTick = 3
ENT.TickInterval = 5
ENT.EffectDuration = 60
ENT.InstantMana = 78
ENT.InstantManaLoseDelay = 15

if SERVER then
    function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetColor(Color(0,38,255,255))	
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then phys:Wake() end
    end

    function ENT:StartTouch(ent)
        if not ent:IsPlayer() then return end

        local choice = math.random(1,3)

        if choice == 1 then
            ent:ChatPrint("Infused Manamelon juices seem to slowly fill you with power!")
            local ticks = 0
            timer.Create("WatermelonEffect1_"..ent:SteamID64(), self.TickInterval, self.EffectDuration / self.TickInterval, function()
                if not IsValid(ent) then timer.Remove("WatermelonEffect1_"..ent:SteamID64()) return end
                ent:GiveAmmo(3, "book_mana")
                ticks = ticks + 1
            end)

        elseif choice == 2 then
            ent:ChatPrint("Infused Manamelon juices seem to slowly drain your power!")
            local ticks = 0
            timer.Create("WatermelonEffect2_"..ent:SteamID64(), self.TickInterval, self.EffectDuration / self.TickInterval, function()
                if not IsValid(ent) then timer.Remove("WatermelonEffect2_"..ent:SteamID64()) return end
                local current = ent:GetAmmoCount("book_mana")
                if current > 0 then
                    ent:RemoveAmmo(3, "book_mana")
                end
                ticks = ticks + 1
            end)

        elseif choice == 3 then
            ent:ChatPrint("You feel a strong mana-surge!")
            ent:GiveAmmo(self.InstantMana, "book_mana")

            timer.Simple(self.InstantManaLoseDelay, function()
                if not IsValid(ent) then return end
                ent:SetAmmo(0, "book_mana")
                ent:ChatPrint("Mana seems to leave your body with melon juices...")
            end)
        end

        self:EmitSound("physics/flesh/flesh_bloody_break.wav", 75, 100)
        self:Remove()
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()
        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,20)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Infused Manamelon", "DermaLarge", 0, 0, Color(0,0,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end