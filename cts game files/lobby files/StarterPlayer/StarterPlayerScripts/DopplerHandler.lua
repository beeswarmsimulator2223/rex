-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.DopplerHandler
-- Decompile time: 24.41 ms

local v1
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Projectiles = workspace.Projectiles
local CurrentCamera = workspace.CurrentCamera
local u14 = {hearOwnProjectiles = false}
local u15 = {}
local u16 = {}
local u17 = {}
local FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
local ShakeConfig = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

Projectiles.ChildAdded:Connect(function(a1) -- Line: 21; upvalues: u17 (val)
    if a1:IsA("BasePart") then
        u17[a1] = (tick())
    end
end)

Projectiles.ChildRemoved:Connect(function(a1) -- Line: 27; upvalues: u17 (val), u15 (val)
    u17[a1] = nil
    u15[a1] = nil
end)

for k, v in pairs(script.Calibre:GetChildren()) do
    v1 = tonumber((v.Name:match("(%d+)")))

    if v1 then
        table.insert(u16, v1)
    end
end

table.sort(u16)

local function findClosestCaliber(a1) -- Line: 40; upvalues: u16 (val)
    local v1 = u16[1]

    for i, v in ipairs(u16) do
        if (math.abs(v - a1)) < math.abs(v1 - a1) then
            v1 = v
        end
    end

    return (tostring(v1))
end

local function calculatePitch(a1) -- Line: 50
    return (math.clamp(1 - (a1 - 5.56) / 50, 0.85, 1.15)) + math.random(-5, 5) * 0.03
end

local function calculateRocketPitch() -- Line: 55
    return 1 + math.random(-25, 25) * 0.01
end

local function calculatePitchAttenuation(a1, a2) -- Line: 59
    return (math.max(0.6, 1 - a1 / a2 * 0.4))
end

local u65 = {}

Projectiles.ChildAdded:Connect(function(a1) -- Line: 66; upvalues: CollectionService (val), u65 (val)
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

        u65[a1] = {
            hasPassed = false,
            soundTimeOffset = 0,
            spawnTime = tick(),
            rocketPitch = v1,
            boosterPitch = v2,
        }
    end
end)

;(game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 95; upvalues: u65 (val)
    for k in pairs(u65) do
        if not k:IsDescendantOf(game) then
            u65[k] = nil
        end
    end
end)

RunService.Heartbeat:Connect(function(a1)
    -- Line: 103
    -- upvalues: CurrentCamera (val), Projectiles (val), CollectionService (val), u65 (val), ShakeConfig (val)
    -- upvalues: FreeCamShake (val)
    local BoostMotor, BoostMotor_2, Magnitude, RocketMotor, RocketMotor_2, ShockSound, Unit, v1, v2, v3, v4, v5, v6,
        v7, v8, v9
    local Position = CurrentCamera.CFrame.Position
    local v10 = a1

    for k, v in pairs(Projectiles:GetChildren()) do
        if CollectionService:HasTag(v, "ATGMShell") then
            if not u65[v] then
                v7 = 1 + math.random(-25, 25) * 0.01
                v8 = 1 + math.random(-25, 25) * 0.01
                v1 = {
                    hasPassed = false,
                    soundTimeOffset = 0,
                    spawnTime = tick(),
                    rocketPitch = v7,
                    boosterPitch = v8,
                }
                u65[v] = v1
                RocketMotor = v:FindFirstChild("RocketMotor")

                if RocketMotor and RocketMotor:IsA("Sound") then
                    RocketMotor:SetAttribute("BasePitch", RocketMotor.PlaybackSpeed)

                    RocketMotor.PlaybackSpeed = RocketMotor.PlaybackSpeed * v7
                end

                BoostMotor = v:FindFirstChild("BoostMotor")

                if BoostMotor and BoostMotor:IsA("Sound") then
                    BoostMotor:SetAttribute("BasePitch", BoostMotor.PlaybackSpeed)

                    BoostMotor.PlaybackSpeed = BoostMotor.PlaybackSpeed * v8
                end
            end

            v7 = v.Size.Y / 3.57 * 1000
            RocketMotor_2 = v:FindFirstChild("RocketMotor")

            if RocketMotor_2 then
                v9 = u65[v]
                v1 = v9.lastcf and (v.CFrame.Position - v9.lastcf.Position) / v10
                    or Vector3.new(0, 0, 0)
                v9.lastcf = v.CFrame
                Unit = (Position - v.Position).Unit
                Magnitude = (Position - v.Position).Magnitude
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
                        v5 = ShakeConfig.calculateShakeFlyBy(v7, v.Position)
                        FreeCamShake:Fire(v5.intensity, v5.roughness, v5.fadeIn, v5.fadeOut)

                        ShockSound = v:FindFirstChild("ShockSound")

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

                BoostMotor_2 = v:FindFirstChild("BoostMotor")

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
    -- upvalues: CurrentCamera (val), Projectiles (val), CollectionService (val), u14 (val), u15 (val), u17 (val)
    -- upvalues: ShakeConfig (val), FreeCamShake (val), findClosestCaliber (val)
    local Magnitude, Position_2, Unit, Unit_2, v1, v2, v3
    local Position = CurrentCamera.CFrame.Position

    for k, v in pairs(Projectiles:GetChildren()) do
        if not CollectionService:HasTag(v, "ATGMShell") then
            v2 = v:HasTag("own")

            if not v2 then
                if v:IsA("BasePart") and not u15[v] then
                    v3 = u17[v]

                    if v3 and not (tick() - v3 < 0.2) then
                        Position_2 = v.Position

                        if not (892.5 < (Position - Position_2).Magnitude) then
                            local AssemblyLinearVelocity = v.AssemblyLinearVelocity
                            Unit = (Position - Position_2).Unit
                            Unit_2 = AssemblyLinearVelocity.Unit
                            Magnitude = (Position_2 + Unit_2 * (Position - Position_2):Dot(Unit_2) - Position).Magnitude

                            if Magnitude <= 3570 then
                                v1 = AssemblyLinearVelocity:Dot(Unit)

                                if v1 < 0 then
                                    local u71 = v.Size.Y / 3.57 * 1000
                                    u15[v] = true
                                    v3 = 0
                                    v1 = ShakeConfig.calculateShakeFlyBy(u71, v.Position)

                                    FreeCamShake:Fire(v1.intensity, v1.roughness, v1.fadeIn, v1.fadeOut)

                                    if AssemblyLinearVelocity.Magnitude < 1224.51 then
                                        v3 = (Magnitude - 35.699999999999996) / 1224.51
                                    end

                                    if not v2 or u14.hearOwnProjectiles then
                                        task.delay(
                                            v3,
                                            function()
                                                -- Line: 263
                                                -- upvalues: v (val), findClosestCaliber (upval), u71 (val)
                                                -- upvalues: Position (val), AssemblyLinearVelocity (val)
                                                if v.Parent then
                                                    local v1 = findClosestCaliber(u71)
                                                    local v2 = script.Calibre:FindFirstChild(v1)

                                                    if v2 then
                                                        v1 = v2:Clone()
                                                        v1.Parent = workspace
                                                        local v3 = (Position - v.Position).Magnitude
                                                            / 3.57
                                                        local Volume = v1.Volume
                                                        v1.Volume = math.min(Volume / (v3 / 80) ^ 2, Volume)
                                                        v1.Pitch = (math.clamp(1 - (u71 - 5.56) / 50, 0.85, 1.15))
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
            elseif u14.hearOwnProjectiles and v:IsA("BasePart") and not u15[v] then
                v3 = u17[v]

                if v3 and not (tick() - v3 < 0.2) then
                    Position_2 = v.Position

                    if not (892.5 < (Position - Position_2).Magnitude) then
                        local AssemblyLinearVelocity = v.AssemblyLinearVelocity
                        Unit = (Position - Position_2).Unit
                        Unit_2 = AssemblyLinearVelocity.Unit
                        Magnitude = (Position_2 + Unit_2 * (Position - Position_2):Dot(Unit_2) - Position).Magnitude

                        if Magnitude <= 3570 then
                            v1 = AssemblyLinearVelocity:Dot(Unit)

                            if v1 < 0 then
                                local u71 = v.Size.Y / 3.57 * 1000
                                u15[v] = true
                                v3 = 0
                                v1 = ShakeConfig.calculateShakeFlyBy(u71, v.Position)

                                FreeCamShake:Fire(v1.intensity, v1.roughness, v1.fadeIn, v1.fadeOut)

                                if AssemblyLinearVelocity.Magnitude < 1224.51 then
                                    v3 = (Magnitude - 35.699999999999996) / 1224.51
                                end

                                if not v2 or u14.hearOwnProjectiles then
                                    task.delay(
                                        v3,
                                        function()
                                            -- Line: 263
                                            -- upvalues: v (val), findClosestCaliber (upval), u71 (val), Position (val)
                                            -- upvalues: AssemblyLinearVelocity (val)
                                            if v.Parent then
                                                local v1 = findClosestCaliber(u71)
                                                local v2 = script.Calibre:FindFirstChild(v1)

                                                if v2 then
                                                    v1 = v2:Clone()
                                                    v1.Parent = workspace
                                                    local v3 = (Position - v.Position).Magnitude / 3.57
                                                    local Volume = v1.Volume
                                                    v1.Volume = math.min(Volume / (v3 / 80) ^ 2, Volume)
                                                    v1.Pitch = (math.clamp(1 - (u71 - 5.56) / 50, 0.85, 1.15))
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