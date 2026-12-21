AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"

ENT.PrintName = "Flesh Projectile"
ENT.Spawnable = false
ENT.WElements = {


	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(-0.324, 0.451, -1.772), angle = Angle(-2.264, 52.075, -13.585), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(-0.119, 1.59, -0.532), angle = Angle(-2.264, -180, 65.66), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(0.511, 0.627, -0.442), angle = Angle(-2.264, -92.83, 65.66), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(-0.193, -0.904, 0.921), angle = Angle(180, 56.604, 45.283), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(1.328, -0.742, 0.835), angle = Angle(180, -52.075, 45.283), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(1.066, -0.754, -0.736), angle = Angle(15.849, -49.811, 31.698), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "static_prop", rel = "", pos = Vector(-0.544, 0.015, -0.387), angle = Angle(15.849, 45.283, 24.906), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}
ENT.WElementsJiggle = {
    ["Base"] = true,
}
if SERVER then

function ENT:Initialize()
    self:SetModel("models/Gibs/HGIBS.mdl")
    self:SetMaterial("models/flesh")
   -- self:SetColor(Color(150,50,50))
		if self.IsLich == 1 then 
		self:SetColor(Color(0,255,0)) 
 projcol = Color(0,255,0)
		end
			if self.IsLich == 0 then 
		self:SetColor(Color(150,50,50))
 projcol = Color(150,50,50)
		end
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:SetMass(2)
    end

    self.SpawnTime = CurTime()
    self.LifeTime = 5
	
	util.SpriteTrail(
    self,                
    0,                     
    projcol,     
    false,                  
    8,                      
    0,                     
    0.3,                    
    1 / (8 + 0) * 0.5,     
   "trails/smoke"         
)
end

function ENT:Think()
    if CurTime() > self.SpawnTime + self.LifeTime then
        self:Remove()
    end
end

function ENT:PhysicsCollide(data, phys)
    local hitEnt = data.HitEntity
	    local owner = self.RealOwner or self:GetOwner()

    if IsValid(hitEnt) and (hitEnt:IsPlayer() or hitEnt:IsNPC()) then
        local dmg = DamageInfo()
        dmg:SetDamage(20)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_BULLET)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end

        hitEnt:TakeDamageInfo(dmg)
    end

    self:EmitSound("physics/flesh/flesh_squishy_impact_hard1.wav", 70, 100)

    self:Remove()
end

end