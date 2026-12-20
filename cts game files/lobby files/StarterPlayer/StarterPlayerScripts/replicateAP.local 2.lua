-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["replicateAP.local 2"]
-- Decompile time: 12.53 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local Debris = game:GetService("Debris")

game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles", 5)

local ImpactSounds = game.ReplicatedStorage.VehicleModuleScripts.ImpactSounds
local CamShakeGun = require(game.ReplicatedStorage.VehicleModuleScripts.CamShakeGun)
local CurrentCamera = workspace.CurrentCamera

game:GetService("PhysicsService")
game:GetService("RunService")

local ViewportSize = workspace.CurrentCamera.ViewportSize
local ImpactFXModule = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactFXModule)
local ImpactSoundPool = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactSoundPool)
local u56 = {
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

game.ReplicatedStorage.ReplicatorHit.OnClientEvent:Connect(function(...)
    -- Line: 20
    -- upvalues: ShakeConfig (val), u56 (val), ImpactSounds (val), ImpactSoundPool (val), FreeCamShake (val)
    -- upvalues: ImpactFXModule (val), LocalPlayer (val), CurrentCamera (val), CamShakeGun (val), Debris (val)
    local v1 = {...}
    local u2 = v1[1]

    if not u2[5] then
        return
    end

    local u9 = Instance.new("Attachment", workspace.Terrain)
    u9.CFrame = CFrame.new(u2[1], u2[1] + u2[2])
    local u27 = math.abs((workspace.CurrentCamera.CFrame.Position - u9.CFrame.Position).Magnitude)
        / 3.57
        / 343
    local u28 = u2[1]
    local u29 = u2[3]
    local u30 = u2[6]
    local Name = u2[5].Name
    local u33 = u2[16]
    local u38 = ShakeConfig.calculateShakeImpact(u29, u9.WorldPosition)

    local function createSound()
        -- Line: 39
        -- upvalues: u30 (val), u2 (val), u33 (val), u56 (upval), ImpactSounds (upval), u29 (val)
        -- upvalues: ImpactSoundPool (upval), u9 (val), u27 (val), FreeCamShake (upval), u38 (val)
        if not u30 or not u2[4] then
            return
        end

        local v1 = nil
        local v2 = nil

        local function pickSound(a1) -- Line: 46
            local Children = a1 and a1:GetChildren()

            if Children and #Children ~= 0 then
                return Children[math.random(1, #Children)]
            end

            return nil
        end

        if u33 == "Normal" then
            v1 = u2[4]
        elseif u33 == "Terrain" or table.find(u56, u30.Material) then
            local GroundSounds = ImpactSounds:FindFirstChild("GroundSounds")
            local Children_5 = GroundSounds and GroundSounds:GetChildren()

            if if not Children_5 then
                nil
            else
                if #Children_5 ~= 0 then Children_5[math.random(1, #Children_5)] else nil then
                v2 = 10 / math.sqrt(u29)
            end
        elseif u33 == "Ricochet" then
            if u29 < 40 then
                local Light = ImpactSounds.RicochetSounds.Light
                local Children = Light and Light:GetChildren()
                v1 = if not Children then
                    nil
                else
                    if #Children ~= 0 then Children[math.random(1, #Children)] else nil
            else
                local Children_3, Children_4, Heavy, MediumHeavy

                if not (u29 >= 40) then
                    if not (u29 > 90) or not (u29 <= 120) then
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
                elseif u29 <= 90 then
                    local Medium = ImpactSounds.RicochetSounds.Medium
                    local Children_2 = Medium and Medium:GetChildren()
                    v1 = if not Children_2 then
                        nil
                    else
                        if #Children_2 ~= 0 then
                            Children_2[math.random(1, #Children_2)]
                        else
                            nil
                elseif not (u29 > 90) or not (u29 <= 120) then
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

        if not v1 then
            return
        end

        ImpactSoundPool.play(v1, u9.WorldPosition, math.clamp(math.sqrt(u2[3]) * 0.3 / 10, 0, 1), (v2 or v1.PlaybackSpeed) * math.random(900, 1100) / 1000)

        if u27 < 0.03 then
            FreeCamShake:Fire(u38.intensity, u38.roughness, u38.fadeIn, u38.fadeOut)
            return
        end

        task.delay(
            u27,
            function() -- Line: 85; upvalues: FreeCamShake (upval), u38 (upval)
                FreeCamShake:Fire(u38.intensity, u38.roughness, u38.fadeIn, u38.fadeOut)
            end
        )
    end

    local function createImpactFX()
        -- Line: 91
        -- upvalues: u9 (val), u2 (val), u30 (val), u56 (upval), ImpactFXModule (upval), u29 (val), Name (val)
        if shared.ImpactLight.Value then
            local v1 = Instance.new("PointLight", u9)
            v1.Range = 3 * (u2[3] / 40) ^ 2
            v1.Brightness = 1
            v1.Shadows = true
            v1.Enabled = true

            ;(game:GetService("TweenService")):Create(
                v1,
                TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Brightness = 0}
            ):Play()
        end

        if not u30 then
            return
        end

        if u30.Name ~= "Terrain" and not table.find(u56, u30.Material) then
            if u30:IsDescendantOf(workspace.Vehicles) then
                ImpactFXModule.TankFX(u9, u29, Name)
                return
            end

            ImpactFXModule.MetalFX(u9, u29, Name)

            return
        end

        ImpactFXModule.DirtFX(u9, u29, Name)
    end

    task.defer(function()
        -- Line: 111
        -- upvalues: createImpactFX (val), createSound (val), u29 (val), LocalPlayer (upval), u28 (val)
        -- upvalues: CurrentCamera (upval), CamShakeGun (upval), Debris (upval), u9 (val), u2 (val)
        createImpactFX()
        createSound()

        local v1 = u29 / 8 / 2
        local v2 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        v2 = math.clamp(1 - (math.min(v2 and (u28 - v2.HullNode.Position).Magnitude or 1000, (u28 - CurrentCamera.CFrame.Position).Magnitude) - 14.28) / v1, 0, 1)
            / 2

        CamShakeGun.ShakeCam(u29, v2)
        Debris:AddItem(u9, math.max((math.clamp((u2[3] / 20) ^ 2 * 0.4, 0.2, 20))), (math.clamp(u2[3] / 20 * 0.4, 0.2, 20)))
    end)
end)