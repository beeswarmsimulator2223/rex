-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["GaragePreviewV5.local 2"]
-- Decompile time: 14.46 ms

if workspace:GetAttribute("UseQhassisV5") ~= true then
    return
end

local RunService = game:GetService("RunService")
local Physics = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.Physics)
local SuspensionTuning = require(game.ReplicatedStorage:WaitForChild("SuspensionTuning"))
local VehiclesGarage = workspace:WaitForChild("VehiclesGarage")
local u30 = {}

local function attachLock(a1) -- Line: 35
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "GaragePreviewLockAtt"
    Attachment.Parent = a1
    local LinearVelocity = Instance.new("LinearVelocity")
    LinearVelocity.Name = "GaragePreviewLockLV"
    LinearVelocity.Attachment0 = Attachment
    LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    LinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
    LinearVelocity.PrimaryTangentAxis = Vector3.new(1, 0, 0)
    LinearVelocity.SecondaryTangentAxis = Vector3.new(0, 0, 1)
    LinearVelocity.PlaneVelocity = Vector2.zero
    LinearVelocity.ForceLimitMode = Enum.ForceLimitMode.Magnitude
    LinearVelocity.MaxForce = (1 / 0)
    LinearVelocity.Parent = a1

    return LinearVelocity, Attachment
end

local function hasServerSpringSetup(a1) -- Line: 55
    return a1:FindFirstChild("ProxyRef", true) ~= nil
end

local function scheduleUnanchorFallback(a1, a2) -- Line: 59; upvalues: VehiclesGarage (val)
    task.spawn(function() -- Line: 60; upvalues: a1 (val), a2 (val), VehiclesGarage (upval)
        local v1 = os.clock() + 2

        while os.clock() < v1 do
            if a1.Parent and a2.Parent == VehiclesGarage then
                if not a1.Anchored then
                    return
                end

                task.wait(0.1)
                continue
            end

            return
        end

        if a1.Parent and a2.Parent == VehiclesGarage and a1.Anchored then
            a1.Anchored = false
        end
    end)
end

local function setup(a1)
    -- Line: 76
    -- upvalues: u30 (val), VehiclesGarage (val), Physics (val), attachLock (val), SuspensionTuning (val)
    -- upvalues: RunService (val)
    if u30[a1] or not a1:IsA("Model") then
        return
    end

    if a1:GetAttribute("heli") ~= true and a1:GetAttribute("plane") ~= true then
        local Ready = a1:WaitForChild("Ready", 30)

        if not Ready then
            return
        end

        if Ready:IsA("BoolValue") and Ready.Value ~= true then
            repeat
                Ready.Changed:Wait()
            until Ready.Value == true or a1.Parent ~= VehiclesGarage
        end

        if a1.Parent ~= VehiclesGarage then
            return
        end

        local HullNode = a1:WaitForChild("HullNode", 10)

        if not HullNode then
            return
        end

        task.wait()

        if a1.Parent ~= VehiclesGarage then
            return
        end

        local u54 = not (a1:FindFirstChild("ProxyRef", true) ~= nil)
        local Anchored = HullNode.Anchored
        local success, err = pcall(function() -- Line: 100; upvalues: Physics (upval), u54 (val), a1 (val)
            local v1 = Physics.new()

            if u54 then
                v1:setup(a1)
            end

            v1:init(a1)

            return v1
        end)

        if u54 and HullNode.Parent then
            HullNode.Anchored = Anchored

            if Anchored then
                task.spawn(function() -- Line: 60; upvalues: HullNode (val), a1 (val), VehiclesGarage (upval)
                    local v1 = os.clock() + 2

                    while os.clock() < v1 do
                        if HullNode.Parent and a1.Parent == VehiclesGarage then
                            if not HullNode.Anchored then
                                return
                            end

                            task.wait(0.1)
                            continue
                        end

                        return
                    end

                    if HullNode.Parent and a1.Parent == VehiclesGarage and HullNode.Anchored then
                        HullNode.Anchored = false
                    end
                end)
            end
        end

        if success and err then
            local v1, v2 = attachLock(HullNode)
            local suspension = err.suspension
            local v3 = false

            for i, v in ipairs(suspension.wheels) do
                if v.spring and v.spring.MaxForce == 0 then
                    v3 = true
                    break
                end
            end

            if v3 then
                local v4 = RaycastParams.new()
                v4.ExcludeInstances = {a1}
                v4.IgnoreWater = true
                local v5 = HullNode.Position + Vector3.new(0, 50, 0)
                local v6 = workspace:Raycast(v5, Vector3.new(0, -200, 0), v4)

                if v6 then
                    v5 = 0
                    v4 = 0

                    for i2, i3 in ipairs(suspension.wheels) do
                        if not i3.fixedWheel then
                            v5 = v5 + i3.radius
                            v4 = v4 + 1
                        end
                    end

                    v5 = if not (v4 > 0) then 1 else v5 / v4
                    v4 = v6.Position.Y + suspension.SPRING_FREE_LENGTH + v5

                    if v4 < HullNode.Position.Y then
                        HullNode.CFrame = HullNode.CFrame
                            + Vector3.new(0, v4 - HullNode.Position.Y, 0)
                    end

                    suspension:refreshProxies()
                    suspension:refreshForces()
                end
            end

            SuspensionTuning.applyChassisAttributes(err, a1)

            local v7 = {}
            table.insert(
                v7,
                (RunService.Stepped:Connect(function(a1_2, a2)
                    -- Line: 163
                    -- upvalues: a1 (val), VehiclesGarage (upval), err (val)
                    if a2 == 0 then
                        return
                    end

                    if a1.Parent == VehiclesGarage and err.body and err.body.Parent then
                        err:step(a2, 0, 0)
                    end
                end))
            )

            table.insert(
                v7,
                (RunService.Heartbeat:Connect(function()
                    -- Line: 171
                    -- upvalues: a1 (val), VehiclesGarage (upval), err (val)
                    if a1.Parent == VehiclesGarage and err.body and err.body.Parent then
                        err.suspension:poseAnchoredWheels()
                        err.suspension:refreshProxies()
                        err.suspension:refreshForces()
                    end
                end))
            )

            u30[a1] = {physics = err, conns = v7, lockLV = v1, lockAtt = v2}
            local GaragePreviewAck = game.ReplicatedStorage:FindFirstChild("GaragePreviewAck")

            if GaragePreviewAck then
                GaragePreviewAck:FireServer(a1)
            end

            return
        end

        warn("[GaragePreviewV5] Physics setup/init failed for", a1:GetFullName(), err)
    end
end

for i, v in ipairs(VehiclesGarage:GetChildren()) do
    task.spawn(setup, v)
end

VehiclesGarage.ChildAdded:Connect(function(a1) -- Line: 197; upvalues: setup (val)
    task.spawn(setup, a1)
end)

VehiclesGarage.ChildRemoved:Connect(function(a1) -- Line: 14; upvalues: u30 (val)
    local u2 = u30[a1]

    if not u2 then
        return
    end

    u30[a1] = nil

    for i, v in ipairs(u2.conns) do
        pcall(function() -- Line: 19; upvalues: v (val)
            v:Disconnect()
        end)
    end

    if u2.lockLV then
        pcall(function() -- Line: 24; upvalues: u2 (val)
            u2.lockLV:Destroy()
        end)
    end

    if u2.lockAtt then
        pcall(function() -- Line: 29; upvalues: u2 (val)
            u2.lockAtt:Destroy()
        end)
    end
end)