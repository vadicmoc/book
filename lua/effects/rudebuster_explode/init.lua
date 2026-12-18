function EFFECT:Init(data)
    local pos = data:GetOrigin()

    local emitter = ParticleEmitter(pos)

    for i = 1, 12 do
        local p = emitter:Add("particle/particle_smokegrenade", pos)

        if p then
            p:SetVelocity(VectorRand() * 150)
            p:SetDieTime(0.5)
            p:SetStartAlpha(255)
            p:SetEndAlpha(0)
            p:SetStartSize(20)
            p:SetEndSize(60)
            p:SetColor(220,0,255)
            p:SetAirResistance(80)
        end
    end

    emitter:Finish()
end

function EFFECT:Think()
    return false
end

function EFFECT:Render()
end