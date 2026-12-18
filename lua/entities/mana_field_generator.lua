AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Mana-Surge Ore"
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Stations"

ENT.ManaPerTick = 1        
ENT.TickInterval = 1         
ENT.Radius = 200            

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/props_mining/caverocks_cluster02.mdl") 
		self:SetMaterial("effects/screen_monitor_blank")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetColor(Color(55,140,130,255))
        self.NextTick = CurTime() + self.TickInterval
		self.AmbientSound = CreateSound(self, "ambient/energy/force_field_loop1.wav") 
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
                    ply:GiveAmmo(self.ManaPerTick, "book_mana", false)
                end
            end
        end

        self:NextThink(CurTime())
        return true
    end
end

if CLIENT then
    hook.Add("PostDrawTranslucentRenderables", "DrawManaFieldRadius", function()
        for _, ent in pairs(ents.FindByClass("mana_field_generator")) do
            if not IsValid(ent) then continue end

            render.SetColorMaterial()
            render.DrawWireframeSphere(ent:GetPos(), ent.Radius, 30, 30, Color(0, 0, 255, 100))
        end
    end)
end
