AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Flesh Container"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Other"
ENT.Spawnable = true
ENT.AdminOnly = false

ENT.FleshAmount = 10
ENT.BrainAmount = 5
ENT.BoneAmount  = 5
ENT.GutsAmount  = 10

ENT.Model = "models/props_junk/wood_crate001a_damaged.mdl"

if SERVER then

    util.AddNetworkString("Fleshcrafting_Update")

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

        ent.FleshResources = ent.FleshResources or {
            flesh = 0,
            brain = 0,
            bone = 0,
            guts = 0
        }

        ent.FleshResources.flesh = ent.FleshResources.flesh + self.FleshAmount
        ent.FleshResources.brain = ent.FleshResources.brain + self.BrainAmount
        ent.FleshResources.bone  = ent.FleshResources.bone  + self.BoneAmount
        ent.FleshResources.guts  = ent.FleshResources.guts  + self.GutsAmount

        net.Start("Fleshcrafting_Update")
            net.WriteTable(ent.FleshResources)
        net.Send(ent)

        ent:ChatPrint("Collected some flesh resources!")

        self:EmitSound("physics/body/body_medium_break2.wav", 75, 120)

        self:Remove()
    end

end

if CLIENT then

    function ENT:Draw()
        self:DrawModel()

        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,30)

        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Flesh Container",
                "DermaLarge",
                0,
                0,
                Color(180,40,40),
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )
        cam.End3D2D()
    end

end