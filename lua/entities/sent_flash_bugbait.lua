if SERVER then
    AddCSLuaFile()

    util.AddNetworkString("FlashExplosionFX")
    util.AddNetworkString("FlashBlind")
end

AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Flash Bugbait"
ENT.Spawnable = false

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/weapons/w_bugbait.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:SetMass(2)
        end

        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    end
end

-- 💥 Взрыв при первом касании
function ENT:PhysicsCollide(data, phys)
    if SERVER then
        self:Explode()
    end
end
function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos = self:GetPos()

    -- 👉 отправляем эффект клиентам
    net.Start("FlashExplosionFX")
    net.WriteVector(pos)
    net.Broadcast()

    -- 🔊 звук
    self:EmitSound("weapons/bugbait/bugbait_squeeze3.wav", 90, 100)

    -- 👁 ослепление
    local radius = 250

    for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
        if not IsValid(ent) then continue end
        if ent == self:GetOwner() then continue end

        if ent:IsPlayer() then
            self:BlindPlayer(ent)
        end
    end

    self:Remove()
end

-- 👁 Ослепление игрока
function ENT:BlindPlayer(ply)
    if not IsValid(ply) then return end

    local duration = 7

    net.Start("FlashBlind")
    net.WriteFloat(duration)
    net.Send(ply)
end

if CLIENT then
    net.Receive("FlashExplosionFX", function()
        local pos = net.ReadVector()

        local emitter = ParticleEmitter(pos)

        for i = 1, 160 do
            local p = emitter:Add("particle/particle_smokegrenade", pos)
            if p then
                p:SetVelocity(VectorRand() * 200)
                p:SetDieTime(math.Rand(5, 7))
                p:SetStartAlpha(255)
                p:SetEndAlpha(255)
                p:SetStartSize(40)
                p:SetEndSize(160)
                p:SetRoll(math.Rand(0, 360))
                p:SetColor(140, 60, 225)
                p:SetAirResistance(60)
            end
        end

        emitter:Finish()
    end)
end

if CLIENT then
    net.Receive("FlashBlind", function()
        local duration = net.ReadFloat()
        local endTime = CurTime() + duration

        hook.Add("HUDPaint", "FlashEffect", function()
            if CurTime() > endTime then
                hook.Remove("HUDPaint", "FlashEffect")
                return
            end

            local alpha = 255 * ((endTime - CurTime()) / duration)

            surface.SetDrawColor(200, 100, 255, alpha)
            surface.DrawRect(0, 0, ScrW(), ScrH())
        end)
    end)
end