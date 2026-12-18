AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Mana Sources"
ENT.Spawnable = true
ENT.AdminOnly = false

ENT.PrintName = "Leyline Cola Can"

function ENT:Initialize()

    if SERVER then

        self:SetModel("models/props_junk/PopCan01a.mdl")
				self:SetColor(Color(55,0,255,255))	

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)

        self:SetTrigger(true)

        local phys = self:GetPhysicsObject()

        if IsValid(phys) then
            phys:Wake()
        end

    end

end

function ENT:StartTouch(ent)

    if not IsValid(ent) or not ent:IsPlayer() then return end


    if not ent:HasWeapon("weapon_book_cola") then
        ent:Give("weapon_book_cola")
        ent:ChatPrint("You received Leyline Cola!")
        self:EmitSound("npc/scanner/scanner_blip1.wav", 75, 160)
		 self:Remove()
    else
     --   ent:ChatPrint("You already have one")
    end

   
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()
        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,5)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.1)
            draw.SimpleText("Leyline Cola", "DermaLarge", 0, 0, Color(0,0,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end