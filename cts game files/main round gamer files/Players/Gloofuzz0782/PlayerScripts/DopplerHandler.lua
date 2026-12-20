-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.DopplerHandler
-- Decompile time: 13.19 ms

local v1
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Projectiles = workspace.Projectiles
local CurrentCamera = workspace.CurrentCamera
local u14 = {hearOwnProjectiles = false}
local u15 = {}
local u16 = {}
local u17 = {}
local u18 = {}
local u19 = {}

for i, v in ipairs(Projectiles:GetChildren()) do
    u19[v] = true
end

local FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
local ShakeConfig = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

Projectiles.ChildAdded:Connect(function(a1) -- Line: 28; upvalues: u19 (val), u17 (val)
    u19[a1] = true

    if a1:IsA("BasePart") then
        u17[a1] = (tick())
    end
end)

Projectiles.ChildRemoved:Connect(function(a1) -- Line: 35; upvalues: u19 (val), u17 (val), u15 (val), u18 (val)
    u19[a1] = nil
    u17[a1] = nil
    u15[a1] = nil
    u18[a1] = nil
end)

for k, i2 in pairs(script.Calibre:GetChildren()) do
    v1 = tonumber((i2.Name:match("(%d+)")))

    if v1 then
        table.insert(u16, v1)
    end
end

table.sort(u16)

local function findClosestCaliber(a1) -- Line: 50; upvalues: u16 (val)
    local v1 = u16[1]

    for i, v in ipairs(u16) do
        if (math.abs(v - a1)) < math.abs(v1 - a1) then
            v1 = v
        end
    end

    return (tostring(v1))
end

local function calculatePitch(a1) -- Line: 60
    return (math.clamp(1 - (a1 - 5.56) / 50, 0.85, 1.15)) + math.random(-5, 5) * 0.03
end

local function calculateRocketPitch() -- Line: 65
    return 1 + math.random(-25, 25) * 0.01
end

local function calculatePitchAttenuation(a1, a2) -- Line: 69
    return (math.max(0.6, 1 - a1 / a2 * 0.4))
end

Projectiles.ChildAdded:Connect(function(a1) -- Line: 74; upvalues: CollectionService (val), u18 (val)
    if CollectionService:HasTag(a1, "ATGMShell") then
        local v1 = 1 + math.random(-25, 25) * 0.01
        local v2 = 1 + math.random(-25, 25) * 0.01
        local RocketMotor = a1:FindFirstChild("RocketMotor")

        if RocketMotor and RocketMotor:IsA("Sound") then
            RocketMotor:SetAttribute("BasePitch", RocketMotor.PlaybackSpeed)

            RocketMotor.PlaybackSpeed = RocketMotor.PlaybackSpeed * v1
        end

        local BoostMotor = a1:FindFirstChild("BoostMotor")

        if BoostMotor and BoostMotor:IsA("Sound") then
            BoostMotor:SetAttribute("BasePitch", BoostMotor.PlaybackSpeed)

            BoostMotor.PlaybackSpeed = BoostMotor.PlaybackSpeed * v2
        end

        u18[a1] = {
            hasPassed = false,
            soundTimeOffset = 0,
            spawnTime = tick(),
            rocketPitch = v1,
            boosterPitch = v2,
        }
    end
end)

RunService.Heartbeat:Connect(function(a1)
    -- Line: 103
    -- upvalues: CurrentCamera (val), u19 (val), CollectionService (val), u18 (val), ShakeConfig (val)
    -- upvalues: FreeCamShake (val)
    local BoostMotor, BoostMotor_2, Magnitude, RocketMotor, RocketMotor_2, ShockSound, Unit, v1, v2, v3, v4, v5, v6,
        v7, v8, v9
    local Position = CurrentCamera.CFrame.Position
    local v10 = a1

    for k in pairs(u19) do
        if CollectionService:HasTag(k, "ATGMShell") then
            if not u18[k] then
                v7 = 1 + math.random(-25, 25) * 0.01
                v8 = 1 + math.random(-25, 25) * 0.01
                v1 = {
                    hasPassed = false,
                    soundTimeOffset = 0,
                    spawnTime = tick(),
                    rocketPitch = v7,
                    boosterPitch = v8,
                }
                u18[k] = v1
                RocketMotor = k:FindFirstChild("RocketMotor")

                if RocketMotor and RocketMotor:IsA("Sound") then
                    RocketMotor:SetAttribute("BasePitch", RocketMotor.PlaybackSpeed)

                    RocketMotor.PlaybackSpeed = RocketMotor.PlaybackSpeed * v7
                end

                BoostMotor = k:FindFirstChild("BoostMotor")

                if BoostMotor and BoostMotor:IsA("Sound") then
                    BoostMotor:SetAttribute("BasePitch", BoostMotor.PlaybackSpeed)

                    BoostMotor.PlaybackSpeed = BoostMotor.PlaybackSpeed * v8
                end
            end

            v7 = k.Size.Y / 3.57 * 1000
            RocketMotor_2 = k:FindFirstChild("RocketMotor")

            if RocketMotor_2 then
                v9 = u18[k]
                v1 = v9.lastcf and (k.CFrame.Position - v9.lastcf.Position) / v10
                    or Vector3.new(0, 0, 0)
                v9.lastcf = k.CFrame
                Unit = (Position - k.Position).Unit
                Magnitude = (Position - k.Position).Magnitude
                v3 = Magnitude / 3.57
                v4 = v1:Dot(Unit)
                v2 = math.min(1, 100 / Magnitude)
                v1 = Magnitude / 1224.51
                v9.soundTimeOffset = v9.soundTimeOffset + v10

                if v1 <= v9.soundTimeOffset then
                    v5 = math.clamp(1 + v4 / 1224.51 * 4 * v2, 0.6, 4)
                    v6 = math.max(0.6, 1 - v3 / 2000 * 0.4)
                    RocketMotor_2.PlaybackSpeed = RocketMotor_2.PlaybackSpeed
                        + (((RocketMotor_2:GetAttribute("BasePitch")) or 1) * v9.rocketPitch * v5
                            * v6
                            - RocketMotor_2.PlaybackSpeed)
                            * 0.2

                    if not RocketMotor_2.Playing then
                        RocketMotor_2.Playing = true
                    end
                end

                if not (tick() - v9.spawnTime < 1) then
                    if not v9.hasPassed and v4 < 0 then
                        v5 = ShakeConfig.calculateShakeFlyBy(v7, k.Position)
                        FreeCamShake:Fire(v5.intensity, v5.roughness, v5.fadeIn, v5.fadeOut)

                        ShockSound = k:FindFirstChild("ShockSound")

                        if ShockSound
                            and ShockSound:IsA("Sound")
                            and not ShockSound.Playing
                            and Magnitude / 1224.51 <= v9.soundTimeOffset then
                            ShockSound.PlaybackSpeed = math.clamp(1 - v2 / 3570, 0.2, 1)
                            ShockSound:Play()
                        end

                        v9.hasPassed = true
                    end
                elseif v4 < 0 then
                    v9.hasPassed = true
                end

                BoostMotor_2 = k:FindFirstChild("BoostMotor")

                if BoostMotor_2 then
                    if BoostMotor_2.Playing then
                        v5 = BoostMotor_2:GetAttribute("BasePitch") or 1
                        v6 = math.max(0.6, 1 - v3 / 2000 * 0.4)
                        BoostMotor_2.PlaybackSpeed = BoostMotor_2.PlaybackSpeed
                            + ((math.clamp(1 - v2 / 3570, 0.2, 1)) * v5 * v9.boosterPitch
                                * v6
                                - BoostMotor_2.PlaybackSpeed)
                                * 0.2
                    elseif Magnitude / 1224.51 <= v9.soundTimeOffset then
                        v5 = BoostMotor_2:GetAttribute("BasePitch") or 1
                        v6 = math.max(0.6, 1 - v3 / 2000 * 0.4)
                        BoostMotor_2.PlaybackSpeed = math.clamp(1 - v2 / 3570, 0.2, 1) * v5
                            * v9.boosterPitch
                            * v6

                        BoostMotor_2:Play()
                    end
                end
            end
        end
    end
end)

local function toggleHearOwnProjectiles() -- Line: 216; upvalues: u14 (val)
    u14.hearOwnProjectiles = not u14.hearOwnProjectiles
    return u14.hearOwnProjectiles
end

RunService.Heartbeat:Connect(function()
    -- Line: 221
    -- upvalues: CurrentCamera (val), u19 (val), CollectionService (val), u14 (val), u15 (val), u17 (val)
    -- upvalues: ShakeConfig (val), FreeCamShake (val), findClosestCaliber (val)
    local Magnitude, Position_2, Unit, Unit_2, v1, v2, v3
    local Position = CurrentCamera.CFrame.Position

    for k in pairs(u19) do
        if not CollectionService:HasTag(k, "ATGMShell") then
            v2 = k:HasTag("own")

            if not v2 then
                if k:IsA("BasePart") and not u15[k] then
                    v3 = u17[k]

                    if v3 and not (tick() - v3 < 0.2) then
                        Position_2 = k.Position

                        if not (892.5 < (Position - Position_2).Magnitude) then
                            local AssemblyLinearVelocity = k.AssemblyLinearVelocity
                            Unit = (Position - Position_2).Unit
                            Unit_2 = AssemblyLinearVelocity.Unit
                            Magnitude = (Position_2 + Unit_2 * (Position - Position_2):Dot(Unit_2) - Position).Magnitude

                            if Magnitude <= 3570 then
                                v1 = AssemblyLinearVelocity:Dot(Unit)

                                if v1 < 0 then
                                    local u67 = k.Size.Y / 3.57 * 1000
                                    u15[k] = true
                                    v3 = 0
                                    v1 = ShakeConfig.calculateShakeFlyBy(u67, k.Position)

                                    FreeCamShake:Fire(v1.intensity, v1.roughness, v1.fadeIn, v1.fadeOut)

                                    if AssemblyLinearVelocity.Magnitude < 1224.51 then
                                        v3 = (Magnitude - 35.699999999999996) / 1224.51
                                    end

                                    if not v2 or u14.hearOwnProjectiles then
                                        task.delay(
                                            v3,
                                            function()
                                                -- Line: 263
                                                -- upvalues: k (val), findClosestCaliber (upval), u67 (val)
                                                -- upvalues: Position (val), AssemblyLinearVelocity (val)
                                                if k.Parent then
                                                    local v1 = findClosestCaliber(u67)
                                                    local v2 = script.Calibre:FindFirstChild(v1)

                                                    if v2 then
                                                        v1 = v2:Clone()
                                                        v1.Parent = workspace
                                                        local v3 = (Position - k.Position).Magnitude
                                                            / 3.57
                                                        local Volume = v1.Volume
                                                        v1.Volume = math.min(Volume / (v3 / 80) ^ 2, Volume)
                                                        v1.Pitch = (math.clamp(1 - (u67 - 5.56) / 50, 0.85, 1.15))
                                                            + math.random(-5, 5) * 0.03
                                                        v1.PlaybackSpeed = 1
                                                            + AssemblyLinearVelocity.Magnitude / 1224.51
                                                                * 0.1
                                                            + math.random(-5, 5) * 0.1

                                                        v1:Play()
                                                        ;(game:GetService("Debris")):AddItem(v1, v1.TimeLength + 1)
                                                    end
                                                end
                                            end
                                        )
                                    end
                                end
                            end
                        end
                    end
                end
            elseif u14.hearOwnProjectiles and k:IsA("BasePart") and not u15[k] then
                v3 = u17[k]

                if v3 and not (tick() - v3 < 0.2) then
                    Position_2 = k.Position

                    if not (892.5 < (Position - Position_2).Magnitude) then
                        local AssemblyLinearVelocity = k.AssemblyLinearVelocity
                        Unit = (Position - Position_2).Unit
                        Unit_2 = AssemblyLinearVelocity.Unit
                        Magnitude = (Position_2 + Unit_2 * (Position - Position_2):Dot(Unit_2) - Position).Magnitude

                        if Magnitude <= 3570 then
                            v1 = AssemblyLinearVelocity:Dot(Unit)

                            if v1 < 0 then
                                local u67 = k.Size.Y / 3.57 * 1000
                                u15[k] = true
                                v3 = 0
                                v1 = ShakeConfig.calculateShakeFlyBy(u67, k.Position)

                                FreeCamShake:Fire(v1.intensity, v1.roughness, v1.fadeIn, v1.fadeOut)

                                if AssemblyLinearVelocity.Magnitude < 1224.51 then
                                    v3 = (Magnitude - 35.699999999999996) / 1224.51
                                end

                                if not v2 or u14.hearOwnProjectiles then
                                    task.delay(
                                        v3,
                                        function()
                                            -- Line: 263
                                            -- upvalues: k (val), findClosestCaliber (upval), u67 (val), Position (val)
                                            -- upvalues: AssemblyLinearVelocity (val)
                                            if k.Parent then
                                                local v1 = findClosestCaliber(u67)
                                                local v2 = script.Calibre:FindFirstChild(v1)

                                                if v2 then
                                                    v1 = v2:Clone()
                                                    v1.Parent = workspace
                                                    local v3 = (Position - k.Position).Magnitude / 3.57
                                                    local Volume = v1.Volume
                                                    v1.Volume = math.min(Volume / (v3 / 80) ^ 2, Volume)
                                                    v1.Pitch = (math.clamp(1 - (u67 - 5.56) / 50, 0.85, 1.15))
                                                        + math.random(-5, 5) * 0.03
                                                    v1.PlaybackSpeed = 1
                                                        + AssemblyLinearVelocity.Magnitude / 1224.51 * 0.1
                                                        + math.random(-5, 5) * 0.1

                                                    v1:Play()
                                                    ;(game:GetService("Debris")):AddItem(v1, v1.TimeLength + 1)
                                                end
                                            end
                                        end
                                    )
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)