AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Mana-Absrobing Field Generator"
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Stations"


ENT.ManaPerTick = -1          
ENT.TickInterval = 0.7         
ENT.Radius = 350             

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/props_combine/combinethumper002.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        self.NextTick = CurTime() + self.TickInterval
		self.AmbientSound = CreateSound(self, "ambience/mechwhine.wav") 
        self.AmbientSound:Play()
		
    end

function ENT:OnRemove()
        if self.AmbientSound then
            self.AmbientSound:Stop()
        end
    end

    function ENT:Think()
        if CurTime() >= self.NextTick then
            self.NextTick = CurTime() + self.TickInterval

            for _, ply in ipairs(ents.FindInSphere(self:GetPos(), self.Radius)) do
                if IsValid(ply) and ply:IsPlayer() then
               
					ply:RemoveAmmo(1, "book_mana")
                end
            end
        end

        self:NextThink(CurTime())
        return true
    end
end

if CLIENT then
    hook.Add("PostDrawTranslucentRenderables", "DrawManaFieldRadius2", function()
        for _, ent in pairs(ents.FindByClass("mana_absorber")) do
            if not IsValid(ent) then continue end

            render.SetColorMaterial()
            render.DrawWireframeSphere(ent:GetPos(), ent.Radius, 30, 30, Color(255, 0, 0, 100))
        end
    end)
end
