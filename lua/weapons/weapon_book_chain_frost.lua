if SERVER then AddCSLuaFile() end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Chain Frost"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Launch a homing frost projectile that chains between enemies."
SWEP.Instructions = "LMB - Launch Chain Frost at the aimed enemy."

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.HoldType = "slam"
SWEP.VElements = {}
SWEP.WElements = {}
SWEP.ViewModelBoneMods = {}
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.ManaCost = 12
SWEP.Primary.DefaultClip = 12
SWEP.Cooldown = 12
SWEP.ChainRadius = 450
SWEP.ChainSpeed = 300
SWEP.ChainDamage = 24
SWEP.DamagePerBounce = 12
SWEP.NovaDamage = 40
SWEP.OrbitDuration = 1.5

if SERVER then
    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.ChainFrostNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < self.ManaCost then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local trace = owner:GetEyeTrace()
        local target = trace.Entity
        if not IsValid(target) or target == owner then return end
        if not (target:IsPlayer() or target:IsNPC() or target.CreepClass ~= nil) then return end
        if target:IsPlayer() and not target:Alive() then return end
        if (target:IsNPC() or target.CreepClass ~= nil) and target:Health() <= 0 then return end

        if engine.ActiveGamemode() == "dota" then
            if target:IsPlayer() and owner:Team() ~= 0 and target:Team() == owner:Team() then return end
            if target.CreepClass ~= nil then
                local team = tonumber(target.TeamIdAssign) or 0
                if team ~= 0 and team == owner:Team() then return end
            end
        elseif target:IsPlayer() and engine.ActiveGamemode() ~= "sandbox"
            and owner:Team() ~= 0 and target:Team() == owner:Team() then
            return
        end

        local projectile = ents.Create("ent_book_chain_frost")
        if not IsValid(projectile) then return end
        projectile:SetPos(owner:GetShootPos() + owner:GetAimVector() * 24)
        projectile:SetOwner(owner)
        projectile.ChainOwner = owner
        projectile.ChainWeapon = self
        projectile.ChainTarget = target
        projectile.ChainRadius = self.ChainRadius
        projectile.ChainSpeed = self.ChainSpeed
        projectile.ChainDamage = self.ChainDamage
        projectile.DamagePerBounce = self.DamagePerBounce
        projectile.NovaDamage = self.NovaDamage
        projectile.OrbitDuration = self.OrbitDuration
        projectile:Spawn()
        projectile:Activate()

        owner:RemoveAmmo(self.ManaCost, "book_mana")
        owner.ChainFrostNextUse = CurTime() + self.Cooldown
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
        ApplyBookEffect(owner, "chain_frost_cooldown", "Chain Frost Cooldown", self.Cooldown, Color(110, 200, 255))
        timer.Simple(self.Cooldown, function()
            if IsValid(owner) then
                RemoveBookEffect(owner, "chain_frost_cooldown")
            end
        end)
       -- owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 110)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
    end
end
