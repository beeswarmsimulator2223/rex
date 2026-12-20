-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.replicateFloat
-- Decompile time: 13.34 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local FloatShared = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.FloatShared)
local LocalPlayer = Players.LocalPlayer
local v2 = workspace:WaitForChild("Vehicles")
local u24 = {}

local function setupVehicle(a1) -- Line: 29; upvalues: FloatShared (val); types: a1: userdata
    local HullNode = a1:FindFirstChild("HullNode")

    if HullNode and HullNode:IsA("BasePart") then
        local HullStr = a1:FindFirstChild("HullStr")

        if HullStr and HullStr:IsA("StringValue") then
            local Hull = a1:FindFirstChild("Hull")

            if not Hull then
                return nil
            end

            local v1 = Hull:FindFirstChild(HullStr.Value)

            if not v1 then
                return nil
            end

            local v2 = v1:GetAttribute("FloatForce")

            if v2 and v2 ~= 0 then
                local Float, v3, v4
                v2 = v1:GetAttribute("WaterSpeed") or 25
                local v5 = HullNode:FindFirstChild("Left")
                local Right = HullNode:FindFirstChild("Right")
                local VectorForce = v5 and v5:FindFirstChildWhichIsA("VectorForce") or nil
                v5 = Right and Right:FindFirstChildWhichIsA("VectorForce") or nil
                local Attachment0 = VectorForce and VectorForce.Attachment0 or nil
                local Attachment0_2 = v5 and v5.Attachment0 or nil
                v5 = FloatShared.makeWaterSound(HullNode, "FloatWaterReplicate")
                local v6 = RaycastParams.new()
                local v7 = {a1}

                for i, v in ipairs({
                    "Vehicles",
                    "VehiclesSim",
                    "VehiclesGarage",
                    "Projectiles",
                    "Effects",
                    "Debris",
                    "Particles",
                    "Tracers",
                    "Shells",
                    "Casings",
                    "Decals",
                }) do
                    v3 = workspace:FindFirstChild(v)

                    if v3 then
                        table.insert(v7, v3)
                    end
                end

                v6.ExcludeInstances = v7
                v6.IgnoreWater = false
                v7 = {}

                for i2, i3 in ipairs(a1:GetDescendants()) do
                    if i3:IsA("AnimationController") then
                        Float = i3:FindFirstChild("Float")

                        if Float then
                            for i4, j in ipairs(Float:GetChildren()) do
                                if j:IsA("Animation") then
                                    v4 = i3:LoadAnimation(j)
                                    v4.Looped = false
                                    v4.Priority = Enum.AnimationPriority.Action

                                    table.insert(v7, v4)
                                end
                            end
                        end
                    end
                end

                return {
                    waterActivated = false,
                    flapAlpha = 0,
                    chassis = a1,
                    body = HullNode,
                    hullModel = v1,
                    maxSwimSpeed = v2,
                    leftSource = Attachment0,
                    rightSource = Attachment0_2,
                    waterSound = v5,
                    rayParams = v6,
                    flapTracks = v7,
                }
            end

            return nil
        end

        return nil
    end

    return nil
end

local function updateFlap(a1, a2) -- Line: 100; types: a1: table, a2: number
    local Length, v1, v2

    if #a1.flapTracks == 0 then
        return
    end

    local v3 = if not a1.waterActivated then 0 else 1

    for i, v in ipairs(a1.flapTracks) do
        if not v.IsPlaying then
            v:Play(0)
            v:AdjustSpeed(0)
        end

        Length = v.Length

        if Length > 0 then
            v2 = v4 / Length
            v1 = v5.flapAlpha + math.clamp(v3 - v5.flapAlpha, -v2, v2)
            v5.flapAlpha = math.clamp(v1, 0, 1)
            v.TimePosition = v5.flapAlpha * Length
        end
    end
end

local function idleRigs(a1) -- Line: 117; upvalues: FloatShared (val); types: a1: table
    FloatShared.idleSprayRig(a1.leftRig)
    FloatShared.idleSprayRig(a1.rightRig)
end

local function destroyRigs(a1) -- Line: 122; upvalues: FloatShared (val); types: a1: table
    FloatShared.destroySprayRig(a1.leftRig)
    FloatShared.destroySprayRig(a1.rightRig)

    a1.leftRig = nil
    a1.rightRig = nil
end

local function teardown(a1) -- Line: 129; upvalues: FloatShared (val); types: a1: table
    FloatShared.destroySprayRig(a1.leftRig)
    FloatShared.destroySprayRig(a1.rightRig)

    a1.leftRig = nil
    a1.rightRig = nil

    if a1.waterSound then
        a1.waterSound:Destroy()
    end
end

local function stepVehicle(a1, a2)
    -- Line: 136
    -- upvalues: FloatShared (val), updateFlap (val)
    -- types: a1: table, a2: number
    local body = a1.body

    if body and body.Parent and body:IsDescendantOf(workspace) then
        local v1, v2 = FloatShared.detectWater(body, a1.rayParams)
        a1.waterActivated = v1

        updateFlap(a1, a2)

        local AssemblyLinearVelocity = body:GetAttribute("SyncVel") or body.AssemblyLinearVelocity
        local v3 = math.clamp((math.sqrt(AssemblyLinearVelocity.X * AssemblyLinearVelocity.X + AssemblyLinearVelocity.Z * AssemblyLinearVelocity.Z)) / math.max(a1.maxSwimSpeed, 1), 0, 1)

        FloatShared.updateWaterSound(a1.waterSound, a1.waterActivated, v3, a2)

        if not a1.waterActivated
            or not v2
            or not (FloatShared.EMITTER_ACTIVITY_THRESHOLD <= v3) then
            FloatShared.idleSprayRig(a1.leftRig)
            FloatShared.idleSprayRig(a1.rightRig)
        else
            local Back = if not (body.CFrame:VectorToObjectSpace(AssemblyLinearVelocity).Z <= 0) then
                Enum.NormalId.Front
            else
                Enum.NormalId.Back
            local Y = v2.Position.Y
            local LookVector = body.CFrame.LookVector

            if a1.leftSource then
                local leftRig = a1.leftRig
                    or FloatShared.createSprayRig(body, "FloatSprayReplicate")
                a1.leftRig = leftRig

                FloatShared.updateSprayRig(a1.leftRig, a1.leftSource.WorldPosition, Y, LookVector, v3, Back)
            end

            if a1.rightSource then
                local rightRig = a1.rightRig
                    or FloatShared.createSprayRig(body, "FloatSprayReplicate")
                a1.rightRig = rightRig

                FloatShared.updateSprayRig(a1.rightRig, a1.rightSource.WorldPosition, Y, LookVector, v3, Back)
            end
        end

        return true
    end

    return false
end

local function onVehicleAdded(a1)
    -- Line: 174
    -- upvalues: LocalPlayer (val), setupVehicle (val), u24 (val)
    -- types: a1: userdata
    if not a1:IsA("Model")
        or a1.Name == "Chassis" .. tostring(LocalPlayer)
        or a1:GetAttribute("BOT") then
        return
    end

    task.defer(function() -- Line: 179; upvalues: a1 (val), setupVehicle (upval), u24 (upval)
        task.wait(1)

        if not a1:IsDescendantOf(workspace) then
            return
        end

        local v1 = setupVehicle(a1)

        if v1 then
            u24[a1] = v1
        end
    end)
end

for i, v in ipairs(v2:GetChildren()) do
    onVehicleAdded(v)
end

v2.ChildAdded:Connect(onVehicleAdded)

v2.ChildRemoved:Connect(function(a1) -- Line: 189; upvalues: u24 (val), FloatShared (val); types: a1: userdata
    if not a1:IsA("Model") then
        return
    end

    local v1 = u24[a1]

    if v1 then
        FloatShared.destroySprayRig(v1.leftRig)
        FloatShared.destroySprayRig(v1.rightRig)

        v1.leftRig = nil
        v1.rightRig = nil

        if v1.waterSound then
            v1.waterSound:Destroy()
        end

        u24[a1] = nil
    end
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 204; upvalues: u24 (val), stepVehicle (val), FloatShared (val)
    for k, v in pairs(u24) do
        if not stepVehicle(v, a1) then
            FloatShared.destroySprayRig(v.leftRig)
            FloatShared.destroySprayRig(v.rightRig)

            v.leftRig = nil
            v.rightRig = nil

            if v.waterSound then
                v.waterSound:Destroy()
            end

            u24[k] = nil
        end
    end
end)