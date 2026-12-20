-- Script path: game:GetService("ReplicatedStorage").DamageSim.HitFXHE
-- Decompile time: 6.75 ms

local v1 = {}
game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles", 5)
game:GetService("RunService")
game:GetService("PhysicsService")

local ImpactSounds = game.ReplicatedStorage.VehicleModuleScripts.ImpactSounds
local ImpactSoundPool = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactSoundPool)
local ImpactFXModule = require(script.Parent.ImpactFXModule)
local u34 = {
    Enum.Material.Salt,
    Enum.Material.Sand,
    Enum.Material.Sandstone,
    Enum.Material.Basalt,
    Enum.Material.Snow,
    Enum.Material.Brick,
    Enum.Material.Ground,
}

function v1.createSound(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 10
    -- upvalues: u34 (val), ImpactSounds (val), ImpactSoundPool (val)
    local v1 = nil
    local v2 = nil

    local function pickSound(a1) -- Line: 14
        local Children = a1 and a1:GetChildren()

        if Children and #Children ~= 0 then
            return Children[math.random(1, #Children)]
        end

        return nil
    end

    if a5 == "Normal" then
        v1 = a6:FindFirstChild("ImpactSound")
    elseif a5 == "Terrain" or table.find(u34, a7.Material) then
        local GroundSounds = ImpactSounds:FindFirstChild("GroundSounds")
        local Children_5 = GroundSounds and GroundSounds:GetChildren()

        if if not Children_5 then
            nil
        else
            if #Children_5 ~= 0 then Children_5[math.random(1, #Children_5)] else nil then
            v2 = 10 / math.sqrt(a4)
        end
    elseif a5 == "Ricochet" then
        if a4 < 40 then
            local Light = ImpactSounds.RicochetSounds.Light
            local Children = Light and Light:GetChildren()
            v1 = if not Children then
                nil
            else
                if #Children ~= 0 then Children[math.random(1, #Children)] else nil
        else
            local Children_3, Children_4, Heavy, MediumHeavy

            if not (a4 >= 40) then
                if not (a4 > 90) or not (a4 <= 120) then
                    Heavy = ImpactSounds.RicochetSounds.Heavy
                    Children_4 = Heavy and Heavy:GetChildren()
                    v1 = if not Children_4 then
                        nil
                    else
                        if #Children_4 ~= 0 then
                            Children_4[math.random(1, #Children_4)]
                        else
                            nil
                else
                    MediumHeavy = ImpactSounds.RicochetSounds.MediumHeavy
                    Children_3 = MediumHeavy and MediumHeavy:GetChildren()
                    v1 = if not Children_3 then
                        nil
                    else
                        if #Children_3 ~= 0 then
                            Children_3[math.random(1, #Children_3)]
                        else
                            nil
                end
            elseif a4 <= 90 then
                local Medium = ImpactSounds.RicochetSounds.Medium
                local Children_2 = Medium and Medium:GetChildren()
                v1 = if not Children_2 then
                    nil
                else
                    if #Children_2 ~= 0 then Children_2[math.random(1, #Children_2)] else nil
            elseif not (a4 > 90) or not (a4 <= 120) then
                Heavy = ImpactSounds.RicochetSounds.Heavy
                Children_4 = Heavy and Heavy:GetChildren()
                v1 = if not Children_4 then
                    nil
                else
                    if #Children_4 ~= 0 then Children_4[math.random(1, #Children_4)] else nil
            else
                MediumHeavy = ImpactSounds.RicochetSounds.MediumHeavy
                Children_3 = MediumHeavy and MediumHeavy:GetChildren()
                v1 = if not Children_3 then
                    nil
                else
                    if #Children_3 ~= 0 then Children_3[math.random(1, #Children_3)] else nil
            end
        end
    end

    if not v1 then
        warn(string.format("[DamageSim HitFXHE] no impact sound resolved (hitName=%s, caliber=%s) -- check ImpactSounds.GroundSounds / RicochetSounds are populated", tostring(a5), (tostring(a4))))
        return
    end

    ImpactSoundPool.play(v1, a1.WorldPosition, math.clamp(math.sqrt(a4) * 0.3 / 10, 0, 1), (v2 or v1.PlaybackSpeed) * math.random(900, 1100) / 1000)
end

function v1.createImpactFX(a1, a2, a3, a4) -- Line: 53; upvalues: u34 (val), ImpactFXModule (val)
    if a4 == "ATGM" or a4 == "HEAT" then
        a2 = a2 / 1.02
    end

    if not a3 then
        return
    end

    if a3.Name ~= "Terrain" and not table.find(u34, a3.Material) then
        if a3:IsDescendantOf(workspace.VehiclesGarage) then
            ImpactFXModule.TankFXHE(a1, a2, a4)
            return
        end

        ImpactFXModule.MetalFX(a1, a2, a4)

        return
    end

    ImpactFXModule.DirtFX(a1, a2, a4)
end

return v1