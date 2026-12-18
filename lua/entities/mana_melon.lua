AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Manamelon"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Mana Sources"

ENT.Model = "models/props_junk/watermelon01.mdl"
ENT.ManaPerTick = 3
ENT.TickInterval = 5
ENT.EffectDuration = 30
ENT.InstantMana = 5
ENT.InstantManaLoseDelay = 15

if SERVER then
    function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetColor(Color(0,200,200,255))	
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then phys:Wake() end
    end

    function ENT:StartTouch(ent)
        if not ent:IsPlayer() then return end

        local choice = math.random(1,3)

        if choice == 1 then
            ent:ChatPrint("You eat the manamelon. You feel refreshed.")
			ent:GiveAmmo(4, "book_mana")
            local ticks = 0
            timer.Create("WatermelonEffect11_"..ent:SteamID64(), self.TickInterval, self.EffectDuration / self.TickInterval, function()
                if not IsValid(ent) then timer.Remove("WatermelonEffect11_"..ent:SteamID64()) return end
                ent:GiveAmmo(1, "book_mana")
                ticks = ticks + 1
            end)

        elseif choice == 2 then
            ent:ChatPrint("You eat the manamelon. You feel refreshed.")
			ent:GiveAmmo(5, "book_mana")
            local ticks = 0
            timer.Create("WatermelonEffect11_"..ent:SteamID64(), self.TickInterval, self.EffectDuration / self.TickInterval, function()
                if not IsValid(ent) then timer.Remove("WatermelonEffect11_"..ent:SteamID64()) return end
                ent:GiveAmmo(1, "book_mana")
                ticks = ticks + 1
            end)

        elseif choice == 3 then
            ent:ChatPrint("You eat the manamelon. You feel refreshed.")
			ent:GiveAmmo(6, "book_mana")
            local ticks = 0
            timer.Create("WatermelonEffect11_"..ent:SteamID64(), self.TickInterval, self.EffectDuration / self.TickInterval, function()
                if not IsValid(ent) then timer.Remove("WatermelonEffect11_"..ent:SteamID64()) return end
                ent:GiveAmmo(1, "book_mana")
                ticks = ticks + 1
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
            draw.SimpleText("Manamelon", "DermaLarge", 0, 0, Color(0,0,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end