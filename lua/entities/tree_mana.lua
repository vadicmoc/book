AddCSLuaFile()


ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Mana Tree"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Other"

ENT.Spawnable = true
ENT.AdminSpawnable = true

ENT.MaxFruits = 5
ENT.GrowInterval = 15
ENT.DamageToDrop = 100

function ENT:Initialize()
    if CLIENT then return end   

    self:SetModel("models/props_foliage/tree_deciduous_03b.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetColor(Color(0,38,255,255))

    self.VisualFruits = {}
    self.Fruits = 1
    self.DamageStored = 50

    timer.Simple(0, function()
        if IsValid(self) then
            self:UpdateVisualFruits()
        end
    end)

    self:StartGrowing()
end


function ENT:StartGrowing()
    timer.Create("ManaTreeGrow_" .. self:EntIndex(), self.GrowInterval, 0, function()
        if not IsValid(self) then return end

       if self.Fruits < self.MaxFruits then
    self.Fruits = self.Fruits + 1
    self:UpdateVisualFruits()
    self:EmitSound("physics/flesh/flesh_squishy_impact_hard4.wav")
end
end)
end

function ENT:OnTakeDamage(dmginfo)

    local dmg = dmginfo:GetDamage()
    local attacker = dmginfo:GetAttacker()

    self.DamageStored = self.DamageStored + dmg
	local inflictor = dmginfo:GetInflictor()

if IsValid(inflictor) and (inflictor:GetClass() == "behemoth_rocket" or inflictor:GetClass() == "behemoth_rocket_arc") then
	print("…something fell from the undead crown")
        if not self.SecretDropped then
            self.SecretDropped = true
            self:DropDelight(attacker:GetOwner())
        end

        return
    end
    while self.DamageStored >= self.DamageToDrop do
        self.DamageStored = self.DamageStored - self.DamageToDrop

        if self.Fruits > 0 then
            self.Fruits = self.Fruits - 1

            local isBehemothRocket = false
            local rocketOwner = nil

            if IsValid(attacker) and attacker.IsBehemothRocket then
                isBehemothRocket = true
                rocketOwner = attacker:GetOwner()
            end

            if isBehemothRocket and IsValid(rocketOwner) then
                self:DropDelight(rocketOwner)
            else
                self:DropFruit()
            end

            self:UpdateVisualFruits()
            self:EmitSound("physics/wood/wood_plank_break3.wav")
        end
    end
end


function ENT:DropFruit()
    local melon = ents.Create("mana_melon")
    if not IsValid(melon) then return end

    local pos = self:GetPos() + Vector(
        math.random(-30, 30),
        math.random(-30, 30),
        120
    )

    melon:SetPos(pos)
    melon:Spawn()

    local phys = melon:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:ApplyForceCenter(VectorRand() * 50)
    end
end

function ENT:DropDelight(owner)

    local book = ents.Create("weapon_book_blank")
    if not IsValid(book) then return end

    local pos = self:GetPos() + Vector(
        math.random(-30, 30),
        math.random(-30, 30),
        120
    )

    book:SetPos(pos)
    book:Spawn()

    local phys = book:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:ApplyForceCenter(VectorRand() * 150)
    end

    self:EmitSound("garrysmod/save_load1.wav", 100, 15)

end


function ENT:OnRemove()
    timer.Remove("ManaTreeGrow_" .. self:EntIndex())

    if self.VisualFruits then
        for _, v in ipairs(self.VisualFruits) do
            if IsValid(v) then v:Remove() end
        end
    end
end

function ENT:UpdateVisualFruits()
    for i = #self.VisualFruits, self.Fruits + 1, -1 do
        if IsValid(self.VisualFruits[i]) then
            self.VisualFruits[i]:Remove()
        end
        table.remove(self.VisualFruits, i)
    end

    while #self.VisualFruits < self.Fruits do
        local fruit = ents.Create("prop_dynamic")
        if not IsValid(fruit) then return end

        fruit:SetModel("models/props_junk/watermelon01.mdl")
        fruit:SetColor(Color(50, 80, 255))
        fruit:SetParent(self)

        local offset = Vector(
            math.random(-40, 40),
            math.random(-40, 40),
            math.random(40, 80)
        )

        fruit:SetLocalPos(offset)
        fruit:SetLocalAngles(AngleRand())
        fruit:Spawn()

        table.insert(self.VisualFruits, fruit)
    end
end

if CLIENT then
    hook.Add("PreDrawHalos", "BookHaloESP", function()
        for _, ent in pairs(ents.FindByClass("weapon_book_blank")) do
            if IsValid(ent) then
                halo.Add({ent}, Color(255, 0, 0), 8, 8, 8, true, true)
            end
        end
    end)
end