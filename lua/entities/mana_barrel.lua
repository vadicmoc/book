AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Barrel of Mana"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Mana Sources"

ENT.ManaAmount = 32

ENT.Model = "models/props_borealis/bluebarrel001.mdl"

if SERVER then
    function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
        end
    end

    function ENT:StartTouch(ent)
        if not ent:IsPlayer() then return end

        if ent:GetAmmoCount("book_mana") ~= nil then
            ent:GiveAmmo(self.ManaAmount, "book_mana")
        end

        ent:ChatPrint("Gained " .. self.ManaAmount .. " mana!")

        self:EmitSound("npc/scanner/scanner_blip1.wav", 75, 160)

        self:Remove()
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()

        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,35)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Mana", "DermaLarge", 0, 0, Color(0,150,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end