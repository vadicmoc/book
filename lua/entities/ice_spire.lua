AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Ice Spire"
ENT.Spawnable = false
ENT.AdminOnly = false

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/props_canal/bridge_pillar02.mdl")
        self:SetMaterial("models/shiny")
        self:SetColor(Color(120, 200, 255, 255))

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_NONE)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:EnableMotion(false)
            phys:Wake()
        end

        self:SetHealth(100)
        self.DieTime = CurTime() + 10
        self.Holder  = self.Holder

        if IsValid(self.Holder) then
            self.Holder._IceSpire = self

            local holder = self.Holder
            local spire = self
            timer.Simple(0, function()
                if not IsValid(holder) or not IsValid(spire) then return end

                -- Получаем реальный верх коллизии модели
                local mn, mx = spire:GetModelBounds()
                local topZ = spire:GetPos().z + mx.z

                local cur = holder:GetPos()

                -- Ставим владельца чуть выше верхней границы,
                -- чтобы он приземлился на шпиль, а не провалился
                holder:SetPos(Vector(cur.x, cur.y, topZ + 10))
                holder:SetVelocity(Vector(0, 0, 0))

                -- Для надёжности — повторный «толчок» вверх, чтобы
                -- физика точно положила его на коллизию
                timer.Simple(0.05, function()
                    if IsValid(holder) and holder:GetPos().z < topZ then
                        holder:SetPos(Vector(cur.x, cur.y, topZ + 10))
                    end
                end)
            end)
        end
    end

    function ENT:Think()
        if CurTime() > self.DieTime then
            self:Shatter()
            return
        end

        if IsValid(self.Holder) and not self.Holder:Alive() then
            self:Shatter()
            return
        end

        self:NextThink(CurTime())
        return true
    end

    function ENT:OnTakeDamage(dmg)
        local hp = self:Health() or 100
        self:SetHealth(hp - dmg:GetDamage())
        if self:Health() <= 0 then
            self:Shatter()
        end
    end

    function ENT:Shatter()
        if self.Broken then return end
        self.Broken = true

        local pos = self:GetPos()
        local owner = self.Holder

        if IsValid(owner) then
            owner._IceSpire = nil
        end

        for i = 1, 8 do
            local ang = (i / 8) * math.pi * 2
            local dir = Vector(math.cos(ang), math.sin(ang), 0)
            local shard = ents.Create("ice_shard")
            if not IsValid(shard) then continue end
            shard:SetPos(pos + Vector(0, 0, 120))
            shard:SetOwner(IsValid(owner) and owner or self)
            shard:Spawn()
            shard.DieTime = CurTime() + 3
            local phys = shard:GetPhysicsObject()
            if IsValid(phys) then
                phys:SetVelocity(dir * 700 + Vector(0, 0, 300))
            end
        end

        self:EmitSound("physics/glass/glass_largesheet_break1.wav", 110, 100)
        self:Remove()
    end

    function ENT:OnRemove()
        if IsValid(self.Holder) then
            self.Holder._IceSpire = nil
        end
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()

        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos() + Vector(0, 0, 150)
            dlight.r = 120
            dlight.g = 200
            dlight.b = 255
            dlight.brightness = 3
            dlight.Size = 260
            dlight.Decay = 800
            dlight.DieTime = CurTime() + 0.1
        end
    end
end