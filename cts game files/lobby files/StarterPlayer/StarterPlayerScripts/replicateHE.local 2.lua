-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["replicateHE.local 2"]
-- Decompile time: 13.55 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local Debris = game:GetService("Debris")

game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles", 5)

local CurrentCamera = workspace.CurrentCamera
game:GetService("PhysicsService")
game:GetService("RunService")

local CamShakeGun = require(game.ReplicatedStorage.VehicleModuleScripts.CamShakeGun)
local ImpactFXModule = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactFXModule)
local ImpactSoundPool = require(game.ReplicatedStorage.VehicleModuleScripts.ImpactSoundPool)
local u49 = {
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

game.ReplicatedStorage.ReplicatorHE.OnClientEvent:Connect(function(...)
    -- Line: 20
    -- upvalues: ShakeConfig (val), ImpactSoundPool (val), FreeCamShake (val), u49 (val), ImpactFXModule (val)
    -- upvalues: LocalPlayer (val), CurrentCamera (val), CamShakeGun (val), Debris (val)
    local v1 = {...}
    local u2 = v1[1]

    if not u2[5] then
        return
    end

    local u9 = Instance.new("Attachment", workspace.Terrain)
    local u10 = u2[1]
    local u11 = u2[3]
    local u12 = u2[6]
    local v2 = u2[14]
    local Name = u2[5].Name
    u9.CFrame = CFrame.new(u10, u10 + u2[2])
    local u32 = math.abs((workspace.CurrentCamera.CFrame.Position - u9.CFrame.Position).Magnitude)
        / 3.57
        / 343
    local u38 = ShakeConfig.calculateShakeImpact(u11, u9.WorldPosition)

    local function createSound()
        -- Line: 37
        -- upvalues: u2 (val), ImpactSoundPool (upval), u9 (val), u32 (val), FreeCamShake (upval), u38 (val)
        if not u2[4] then
            return
        end

        ImpactSoundPool.play(u2[4], u9.WorldPosition, math.clamp(u2[4].Volume * u2[3] / 120, 0, 1), u2[4].PlaybackSpeed)

        if u32 < 0.03 then
            FreeCamShake:Fire(u38.intensity, u38.roughness, u38.fadeIn, u38.fadeOut)
            return
        end

        task.delay(
            u32,
            function() -- Line: 50; upvalues: FreeCamShake (upval), u38 (upval)
                FreeCamShake:Fire(u38.intensity, u38.roughness, u38.fadeIn, u38.fadeOut)
            end
        )
    end

    local function createImpactFX()
        -- Line: 56
        -- upvalues: Name (val), u11 (ref), u9 (val), u12 (val), u49 (upval), ImpactFXModule (upval)
        if Name == "ATGM" or Name == "HEAT" then
            u11 = u11 / 1.02
        elseif Name ~= "HE" and Name ~= "HESH" then
        end

        if shared.ImpactLight.Value then
            local v1 = Instance.new("PointLight", u9)
            v1.Range = 3 * (u11 / 40) ^ 2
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
            local u52 = Instance.new("BillboardGui", u9)
            u52.StudsOffset = Vector3.new(0, 0, (math.clamp((u11 / 60) ^ 3, 1, 30)))
            local u67 = math.random(-180, 180)
            u52.LightInfluence = 0
            local u77 = string.split(game.ReplicatedStorage.VehicleModuleScripts.Particles.AirBurst.ab.Value)
            local u78 = {}

            task.defer(function() -- Line: 80; upvalues: u77 (val), u52 (val), u67 (val), u11 (upval), u78 (val)
                local v1

                for k, v in next, u77 do
                    v1 = Instance.new("ImageLabel", u52)
                    v1.Rotation = u67
                    u52.Size = UDim2.new(10 * (u11 / 60) ^ 3, 0, 10 * (u11 / 60) ^ 3, 0)
                    v1.Size = UDim2.new(0.001, 0, 0.001, 0)
                    v1.BackgroundTransparency = 1
                    v1.BorderSizePixel = 0
                    v1.Image = v

                    table.insert(u78, v1)
                end

                local _next_2 = next
                local v2 = nil

                for k2, i in _next_2, u78, v2 do
                    i.Size = UDim2.new(1, 0, 1, 0)

                    if k2 ~= 1 then
                        v1 = u78[k2 - 1]
                        v1.Size = UDim2.new(0.001, 0, 0.001, 0)
                    end

                    if not (k2 < 7) then
                        task.wait((math.clamp((k2 - 6) / 10000 * (u11 / 40) ^ 3, 0, 0.2)))
                    else
                        task.wait()
                    end
                end

                task.wait(0.2)

                local v3 = u78[#u78]
                v3.Transparency = 1

                task.wait(0.2)

                for k3, j in next, u78 do
                    j:Destroy()

                    u78[k3] = nil
                end

                return nil
            end)
        end

        if not u12 then
            return
        end

        if u12.Name ~= "Terrain" and not table.find(u49, u12.Material) then
            if u12:IsDescendantOf(workspace.Vehicles) then
                ImpactFXModule.TankFXHE(u9, u11, Name)
                return
            end

            ImpactFXModule.MetalFX(u9, u11, Name)

            return
        end

        ImpactFXModule.DirtFX(u9, u11, Name)
    end

    task.defer(function()
        -- Line: 123
        -- upvalues: createImpactFX (val), createSound (val), u11 (ref), LocalPlayer (upval), u10 (val)
        -- upvalues: CurrentCamera (upval), CamShakeGun (upval), Debris (upval), u9 (val)
        createImpactFX()
        createSound()

        local v1 = u11 / 8
        local v2 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        v2 = math.clamp(1 - (math.min(v2 and (u10 - v2.HullNode.Position).Magnitude or 1000, (u10 - CurrentCamera.CFrame.Position).Magnitude) - 14.28) / v1, 0, 1)

        CamShakeGun.ShakeCam(u11, v2)
        Debris:AddItem(u9, math.max((math.clamp((u11 / 20) ^ 2 * 0.4, 0.2, 20))), (math.clamp(u11 / 20 * 0.4, 0.2, 20)))
    end)
end)