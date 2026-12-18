AddCSLuaFile()

ENT.Base = "thaum_essence_base"
ENT.PrintName = "Essence of Ignis"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true

-- Красный цвет для огня
ENT.EssenceColor = Color(255, 60, 0, 255)

-- Партикл, похожий на пламя свечи.
-- "fire_small_01" — стандартный эффект огня в Garry's Mod.
-- Если его не видно, попробуй "fire_medium_01" или создай свой через particle editor.
ENT.ParticleEffect = "fire_small_01" 
ENT.AspectId = "ignis"