AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"
ENT.PrintName = "Arcane Cloth"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true
ENT.AdminOnly = true


ENT.Model = "models/props_junk/garbage_newspaper001a.mdl"
ENT.WElements = {

	["element_name"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, -31.698, 90), size = Vector(8.142, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furnituremattress002a", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(1.614, 2.843, 1.098), angle = Angle(14.784, 47.941, 84.785), size = Vector(8.142, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furnituremattress002a", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(-0.027, -3.983, 0.807), angle = Angle(-2.264, -66.575, 87.776), size = Vector(8.142, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furnituremattress002a", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(-0.027, -3.983, 0.807), angle = Angle(-2.264, -66.575, 87.776), size = Vector(8.152, 1.01, 1.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(1.614, 2.843, 1.098), angle = Angle(14.784, 47.941, 84.785), size = Vector(8.152, 1.1, 1.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "static_prop", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, -31.698, 90), size = Vector(8.152, 1.01, 1.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} }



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




end
end