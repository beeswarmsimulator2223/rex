-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HitFXHE
-- Decompile time: 11.63 ms

local v1 = {}
game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles", 5)
game:GetService("RunService")
game:GetService("PhysicsService")

local ImpactSounds = game.ReplicatedStorage.VehicleModuleScripts.ImpactSounds
local ImpactSoundPool = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactSoundPool)
local ImpactFXModule = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactFXModule)
local u35 = {
    Enum.Material.Salt,
    Enum.Material.Sand,
    Enum.Material.Sandstone,
    Enum.Material.Basalt,
    Enum.Material.Snow,
    Enum.Material.Brick,
    Enum.Material.Ground,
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
    -- upvalues: u35 (val), ImpactSounds (val), ImpactSoundPool (val), ShakeConfig (val), FreeCamShake (val)
    local v1 = nil
    local v2 = nil

    local function pickSound(a1) -- Line: 33
        local Children = a1 and a1:GetChildren()

        if Children and #Children ~= 0 then
            return Children[math.random(1, #Children)]
        end

        return nil
    end

    if a5 == "Normal" then
        v1 = a6:FindFirstChild("ImpactSound")
    elseif a5 == "Terrain" or table.find(u35, a7.Material) then
        if not (a4 < 40) then
            local GroundSounds = ImpactSounds:FindFirstChild("GroundSounds")
            local Children_6 = GroundSounds and GroundSounds:GetChildren()
            v1 = if not Children_6 then
                nil
            else
                if #Children_6 ~= 0 then Children_6[math.random(1, #Children_6)] else nil
        else
            local GroundSoundsSmall = ImpactSounds:FindFirstChild("GroundSoundsSmall")
            local Children_5 = GroundSoundsSmall and GroundSoundsSmall:GetChildren()
            v1 = if not Children_5 then
                nil
            else
                if #Children_5 ~= 0 then Children_5[math.random(1, #Children_5)] else nil
        end

        if v1 then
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
        warn(string.format("[HitFXHE] no impact sound resolved (hitName=%s, caliber=%s) -- check ReplicatedStorage.VehicleModuleScripts.ImpactSounds has populated GroundSounds / GroundSoundsSmall / RicochetSounds folders", tostring(a5), (tostring(a4))))
        return
    end

    ImpactSoundPool.play(v1, a1.WorldPosition, math.clamp(a4 / 300, 0, 1), (v2 or v1.PlaybackSpeed) * math.random(900, 1100) / 1000)

    local u233 = ShakeConfig.calculateShakeImpact(a4, a1.WorldPosition)

    if a2 < 0.03 then
        FreeCamShake:Fire(u233.intensity, u233.roughness, u233.fadeIn, u233.fadeOut)
        return
    end

    task.delay(
        a2,
        function() -- Line: 80; upvalues: FreeCamShake (upval), u233 (val)
            FreeCamShake:Fire(u233.intensity, u233.roughness, u233.fadeIn, u233.fadeOut)
        end
    )
end

function v1.createImpactFX(a1, a2, a3, a4) -- Line: 86; upvalues: u35 (val), ImpactFXModule (val)
    if a4 == "ATGM" or a4 == "HEAT" then
        a2 = a2 / 1.02
    end

    if shared.ImpactLight.Value then
        local v1 = Instance.new("PointLight", a1)
        v1.Range = 3 * (a2 / 40) ^ 2
        v1.Brightness = 1
        v1.Shadows = true
        v1.Enabled = true

        ;(game:GetService("TweenService")):Create(
            v1,
            TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Brightness = 0}
        ):Play()
    end

    if 0 < shared.ImpactParticles.Value then
        local u52 = Instance.new("BillboardGui", a1)
        u52.LightInfluence = 0.5
        u52.StudsOffset = Vector3.new(0, 0, (math.clamp((a2 / 60) ^ 3, 1, 30)))
        u52.Brightness = 1
        local u69 = math.random(-180, 180)
        local u78 = string.split(game.ReplicatedStorage.VehicleModuleScripts.Particles.AirBurst.ab.Value)
        local u79 = {}

        task.defer(function() -- Line: 106; upvalues: u78 (val), u52 (val), u69 (val), a2 (ref), u79 (val)
            local v1

            for k, v in next, u78 do
                v1 = Instance.new("ImageLabel", u52)
                v1.Rotation = u69
                u52.Size = UDim2.new(10 * (a2 / 60) ^ 3, 0, 10 * (a2 / 60) ^ 3, 0)
                v1.Size = UDim2.new(0.001, 0, 0.001, 0)
                v1.BackgroundTransparency = 1
                v1.BorderSizePixel = 0
                v1.Image = v

                table.insert(u79, v1)
            end

            local _next_2 = next
            local v2 = nil

            for k2, i in _next_2, u79, v2 do
                i.Size = UDim2.new(1, 0, 1, 0)

                if k2 ~= 1 then
                    v1 = u79[k2 - 1]
                    v1.Size = UDim2.new(0.001, 0, 0.001, 0)
                end

                if not (k2 < 7) then
                    wait((math.clamp((k2 - 6) / 10000 * (a2 / 40) ^ 3, 0, 0.2)))
                else
                    wait()
                end
            end

            task.wait(0.2)

            local v3 = u79[#u79]
            v3.Transparency = 1

            task.wait(0.2)

            for k3, j in next, u79 do
                j:Destroy()

                u79[k3] = nil
            end
        end)
    end

    if not a3 then
        if not a3 or not a3:IsDescendantOf(workspace.Vehicles) then
            ImpactFXModule.MetalFX(a1, a2, a4)
        else
            ImpactFXModule.TankFXHE(a1, a2, a4)
        end
    elseif a3.Name == "Terrain" or table.find(u35, a3.Material) then
        ImpactFXModule.DirtFX(a1, a2, a4)
    elseif not a3 or not a3:IsDescendantOf(workspace.Vehicles) then
        ImpactFXModule.MetalFX(a1, a2, a4)
    else
        ImpactFXModule.TankFXHE(a1, a2, a4)
    end
end

return v1