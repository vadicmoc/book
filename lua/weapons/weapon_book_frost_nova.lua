if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Frost Nova"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Create a floating ice orb that damages and pulls nearby enemies."
SWEP.Instructions = "LMB - Create a Frost Nova at the aimed point."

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

SWEP.NovaRadius = 800
SWEP.NovaDamage = 12
SWEP.NovaInterval = 1.25
SWEP.NovaDuration = 15
SWEP.NovaHealth = 200
SWEP.NovaPullForce = 360
SWEP.NovaBreakRadius = 150
SWEP.NovaBreakForce = 650

SWEP.Cooldown = 15
SWEP.ManaCost = 12
SWEP.Primary.DefaultClip = 12

if SERVER then
    local function SpawnFrostNova(owner, weapon, position)
        local nova = ents.Create("ice_frost_nova")
        if not IsValid(nova) then return false end

        nova:SetPos(position)
        nova:SetOwner(owner)
        nova.NovaOwner = owner
        nova.NovaWeapon = weapon
        nova.NovaRadius = weapon.NovaRadius or 800
        nova.NovaDamage = weapon.NovaDamage or 12
        nova.NovaInterval = weapon.NovaInterval or 1.25
        nova.NovaDuration = weapon.NovaDuration or 15
        nova.NovaHealth = weapon.NovaHealth or 200
        nova.NovaPullForce = weapon.NovaPullForce or 180
        nova.NovaBreakRadius = weapon.NovaBreakRadius or 150
        nova.NovaBreakForce = weapon.NovaBreakForce or 650
        nova:Spawn()
        nova:Activate()
     --   nova:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 80, 65)

        return true
    end

    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.FrostNovaNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < 12 then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local trace = owner:GetEyeTrace()
        if not trace.Hit or trace.HitSky then return end

        local position = trace.HitPos + trace.HitNormal * 28
        if not SpawnFrostNova(owner, self, position) then return end

        owner:RemoveAmmo(12, "book_mana")
        owner.FrostNovaNextUse = CurTime() + 15
        self:SetNextPrimaryFire(CurTime() + 15)
        ApplyBookEffect(owner, "frost_nova_duration", "Frost Nova", self.NovaDuration, Color(110, 200, 255))
      --  owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 70)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + 15)
    end
end
