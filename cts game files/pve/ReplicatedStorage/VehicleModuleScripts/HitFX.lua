-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HitFX
-- Decompile time: 10.31 ms

local v1 = {}
game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles", 5)
game:GetService("RunService")
game:GetService("PhysicsService")

local ImpactSounds = game.ReplicatedStorage.VehicleModuleScripts.ImpactSounds
local ImpactSoundPool = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactSoundPool)
local u29 = {
    Enum.Material.Salt,
    Enum.Material.Sand,
    Enum.Material.Sandstone,
    Enum.Material.Basalt,
    Enum.Material.Snow,
    Enum.Material.Brick,
    Enum.Material.Ground,
    Enum.Material.LeafyGrass,
}
local FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
local ShakeConfig = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

function calculateVolumeWithinRange(a1, a2, a3) -- Line: 13
    if a1 < a2 or a3 < a1 then
        return 0
    end

    return ((a1 - a2) / (a3 - a2)) ^ 2
end

function v1.createSound(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 29
    -- upvalues: u29 (val), ImpactSounds (val), ImpactSoundPool (val), ShakeConfig (val), FreeCamShake (val)
    local v1 = nil

    local function pickSound(a1) -- Line: 32
        local Children = a1 and a1:GetChildren()

        if Children and #Children ~= 0 then
            return Children[math.random(1, #Children)]
        end

        return nil
    end

    if a5 == "Normal" then
        v1 = a6:FindFirstChild("ImpactSound")
    else
        local Children_5, Children_6, GroundSounds, GroundSoundsSmall

        if a5 == "Terrain" then
            if not (a4 < 40) then
                GroundSounds = ImpactSounds:FindFirstChild("GroundSounds")
                Children_6 = GroundSounds and GroundSounds:GetChildren()
                v1 = if not Children_6 then
                    nil
                else
                    if #Children_6 ~= 0 then Children_6[math.random(1, #Children_6)] else nil
            else
                GroundSoundsSmall = ImpactSounds:FindFirstChild("GroundSoundsSmall")
                Children_5 = GroundSoundsSmall and GroundSoundsSmall:GetChildren()
                v1 = if not Children_5 then
                    nil
                else
                    if #Children_5 ~= 0 then Children_5[math.random(1, #Children_5)] else nil
            end
        elseif not table.find(u29, a7.Material) then
            if a5 == "Ricochet" then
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
                            if #Children_2 ~= 0 then
                                Children_2[math.random(1, #Children_2)]
                            else
                                nil
                    elseif not (a4 > 90) or not (a4 <= 120) then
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
                end
            end
        elseif not (a4 < 40) then
            GroundSounds = ImpactSounds:FindFirstChild("GroundSounds")
            Children_6 = GroundSounds and GroundSounds:GetChildren()
            v1 = if not Children_6 then
                nil
            else
                if #Children_6 ~= 0 then Children_6[math.random(1, #Children_6)] else nil
        else
            GroundSoundsSmall = ImpactSounds:FindFirstChild("GroundSoundsSmall")
            Children_5 = GroundSoundsSmall and GroundSoundsSmall:GetChildren()
            v1 = if not Children_5 then
                nil
            else
                if #Children_5 ~= 0 then Children_5[math.random(1, #Children_5)] else nil
        end
    end

    if not v1 then
        warn(string.format("[HitFX] no impact sound resolved (hitName=%s, caliber=%s) -- check ReplicatedStorage.VehicleModuleScripts.ImpactSounds has populated GroundSounds / GroundSoundsSmall / RicochetSounds folders", tostring(a5), (tostring(a4))))
        return
    end

    ImpactSoundPool.play(v1, a1.WorldPosition, math.clamp(a4 / 300, 0, 0.4), v1.PlaybackSpeed * math.random(900, 1100) / 1000)

    local u199 = ShakeConfig.calculateShakeImpact(a4, a1.WorldPosition)

    if a2 < 0.03 then
        FreeCamShake:Fire(u199.intensity, u199.roughness, u199.fadeIn, u199.fadeOut)
        return
    end

    task.delay(
        a2,
        function() -- Line: 76; upvalues: FreeCamShake (upval), u199 (val)
            FreeCamShake:Fire(u199.intensity, u199.roughness, u199.fadeIn, u199.fadeOut)
        end
    )
end

local ImpactFXModule = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactFXModule)

function v1.createImpactFX(a1, a2, a3, a4) -- Line: 84; upvalues: u29 (val), ImpactFXModule (val)
    if game:GetService("RunService"):IsServer() then
        return
    end

    if shared.ImpactLight.Value then
        local v1 = Instance.new("PointLight", a1)
        v1.Range = 3 * (a2 / 40) ^ 2
        v1.Brightness = 1
        v1.Shadows = true
        v1.Enabled = true

        ;(game:GetService("TweenService")):Create(
            v1,
            TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Brightness = 0}
        ):Play()
    end

    if not a3 then
        if a3 and a3:IsDescendantOf(workspace.Vehicles) then
            ImpactFXModule.TankFX(a1, a2, a4)
            return
        end

        ImpactFXModule.MetalFX(a1, a2, a4)

        return
    end

    if a3.Name ~= "Terrain" and not table.find(u29, a3.Material) then
        if a3 and a3:IsDescendantOf(workspace.Vehicles) then
            ImpactFXModule.TankFX(a1, a2, a4)
            return
        end

        ImpactFXModule.MetalFX(a1, a2, a4)

        return
    end

    ImpactFXModule.DirtFX(a1, a2, a4)
end

return v1