AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"
ENT.PrintName = "Unknown Research Scroll"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = false
ENT.AdminOnly = false

ENT.Tier = 1
ENT.NoConsume = false
ENT.ResearchId = nil
ENT.CustomName = nil
ENT.Model = "models/hunter/plates/plate075.mdl"
ENT.WElements = {

	["element_name"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "static_prop", rel = "", pos = Vector(0, -24, 3), angle = Angle(0, 0, 90), size = Vector(0.1, 0.1, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_debris/plasterwall034a", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2c.mdl", bone = "static_prop", rel = "", pos = Vector(2, -24, 3), angle = Angle(133.58501, 0, 90), size = Vector(0.1, 0.1, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_debris/plasterwall034a", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.6, 0.6, 0.25), color = Color(250, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 48.302), angle = Angle(0, 0, 0), size = Vector(0.6, 0.6, 0.25), color = Color(250, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }

}

ENT.WElementsJiggle = {
    ["Base"] = true,
}
if SERVER then


      function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetMaterial("Models/effects/vol_light001")
        self:SetColor(Color(255,255,255,255))
        self:SetRenderMode(1)
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
        end

        -- Синхронизация названия на клиент
        if self.CustomName then
            self:SetNWString("ThaumCustomName", self.CustomName)
        end
    end


end

    function ENT:Draw()
        self:DrawModel()

        local text
        local nwName = self:GetNWString("ThaumCustomName", "")
        if nwName ~= "" then
            text = nwName
        elseif self.CustomName and self.CustomName ~= "" then
            text = self.CustomName
        else
            text = "Research Scroll (Tier " .. tostring(self.Tier) .. ")"
        end

        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,20)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText(text, "DermaLarge", 0, 0, Color(255,255,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end