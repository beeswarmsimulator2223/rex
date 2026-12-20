-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.replicateWheels
-- Decompile time: 31.37 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u16 = workspace:WaitForChild("Vehicles")
local CrewRole = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("CrewRole"))
local CrewWelds = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("CrewWelds"))
local Suspension = require(((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("QhassisV5")):WaitForChild("Suspension"))
local TrackUtils = require(((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("BabadooFolder")):WaitForChild("TrackUtils"))
local u75 = workspace.Gravity / 7
local u76 = {}

local function parseSteerMode(a1) -- Line: 67; types: a1: userdata
    local Attribute = a1:GetAttribute("SteerType")

    if Attribute ~= nil and Attribute ~= true and Attribute ~= "Tank" then
        if Attribute ~= false and Attribute ~= "Disabled" then
            local v1 = tonumber(Attribute)

            if v1 then
                return "Ackermann", -v1
            end

            return "Disabled", 0
        end

        return "Disabled", 0
    end

    return "Tank", 0
end

local function setupVehicle(a1) -- Line: 82; upvalues: Suspension (val), u75 (val); types: a1: userdata
    local HullNode = a1:FindFirstChild("HullNode")

    if HullNode and HullNode:IsA("BasePart") then
        local HullStr = a1:FindFirstChild("HullStr")

        if HullStr and HullStr:IsA("StringValue") then
            local Attribute, Attribute_2, Part1, Position, v1, v2, v3, v4, v5, v6, v7
            local Hull = a1:FindFirstChild("Hull") and a1.Hull:FindFirstChild(HullStr.Value)

            if not Hull then
                return nil
            end

            local v8 = Hull:FindFirstChild("Config")
            local Value_2 = 1.5
            local Value_3 = 0.5
            local v9 = 0.6981317007977318
            local Value_4 = 20
            local Value_5 = 0

            if v8 then
                local SpringLength = v8:FindFirstChild("SpringLength")

                if SpringLength and SpringLength:IsA("NumberValue") then
                    Value_2 = SpringLength.Value
                end

                v7 = v8:FindFirstChild("SpringLengthOffset")

                if v7 and v7:IsA("NumberValue") then
                    Value_3 = v7.Value
                end

                v7 = v8:FindFirstChild("SteerSpeed")

                if v7 and v7:IsA("NumberValue") then
                    v9 = v7.Value / 3
                end

                v7 = v8:FindFirstChild("TurnRadius")

                if v7 and v7:IsA("NumberValue") then
                    Value_4 = v7.Value
                end

                v7 = v8:FindFirstChild("TrackThickness")

                if v7 then
                    Value_5 = v7.Value
                end
            end

            v8 = math.max(Value_3, 0) * 2
            v7 = Value_2 + v8
            local v10 = {}
            local v11 = a1

            for i, v in ipairs(a1:GetDescendants()) do
                if v:IsA("Weld") and v.Name == "QhassisWeld" and v.Part0 == HullNode then
                    Part1 = v.Part1

                    if Part1 and Part1:IsA("BasePart") then
                        Attribute = Part1:GetAttribute("RestOffset")

                        if Attribute then
                            Position = Attribute.Position
                            v1 = Attribute - Position
                            v2 = Part1:GetAttribute("FixedWheel") == true
                            Attribute_2 = Part1:GetAttribute("SteerType")

                            if Attribute_2 == nil or Attribute_2 == true or Attribute_2 == "Tank" then
                                v3 = "Tank"
                                v4 = 0
                            elseif Attribute_2 == false then
                                v3 = "Disabled"
                                v4 = 0
                            elseif Attribute_2 ~= "Disabled" then
                                v6 = tonumber(Attribute_2)

                                if not v6 then
                                    v3 = "Disabled"
                                    v4 = 0
                                else
                                    v3 = "Ackermann"
                                    v4 = -v6
                                end
                            else
                                v3 = "Disabled"
                                v4 = 0
                            end

                            v5 = Part1.Size.Y / 2

                            if v3 == "Tank" and not v2 then
                                v5 = v5 + Value_5
                            end

                            v6 = if not v2 then
                                Position + Vector3.new(0, Value_2, 0)
                            else
                                Position
                            table.insert(
                                v10,
                                {
                                    spinAngle = 0,
                                    currentSteer = 0,
                                    part = Part1,
                                    weld = v,
                                    restC0 = Attribute,
                                    restRotation = v1,
                                    localOffset = v6,
                                    radius = v5,
                                    side = if not (0 <= Position.X) then -1 else 1,
                                    steerMode = v3,
                                    ackConvZ = v4,
                                    fixedWheel = v2,
                                    currentLen = if not v2 then Value_2 else 0,
                                }
                            )
                        end
                    end
                end
            end

            if #v10 == 0 then
                return nil
            end

            for i2, i3 in ipairs(v10) do
                Suspension.claimLocalWheel(i3)
            end

            local v12 = RaycastParams.new()
            v12.ExcludeInstances = {v11, workspace.VehiclesSim, workspace.Crates}
            v12.CollisionGroup = "5WHEELS"
            v12.IgnoreWater = true

            return {
                steerReturn = 2.0943951023931953,
                steerSpeedFalloff = 80,
                steerBaseSpeed = 10,
                _lastTankSpinLeft = 0,
                _lastTankSpinRight = 0,
                chassis = v11,
                body = HullNode,
                isBot = v11:GetAttribute("BOT") == true,
                wheels = v10,
                rayParams = v12,
                springFreeLen = Value_2,
                springLenOffset = Value_3,
                droopExt = v8,
                suspMax = v7,
                steerSpeed = v9,
                minTurnRadius = Value_4,
                droopSpeed = u75,
            }
        end

        return nil
    end

    return nil
end

local function computeInferredSteer(a1, a2) -- Line: 191; types: a1: table, a2: userdata
    local CFrame_2 = a2.CFrame
    local Attribute = a2:GetAttribute("SyncVel") or a2.AssemblyLinearVelocity
    local v1 = (a2:GetAttribute("SyncAngVel") or a2.AssemblyAngularVelocity):Dot(CFrame_2.UpVector)
    local v2 = Attribute:Dot(CFrame_2.LookVector)
    local v3 = 0

    if 2 < (math.abs(v2)) then
        v3 = math.clamp(-v1 * a1.minTurnRadius / v2, -1, 1)
    end

    return v3, v2
end

local function updateAckermannSteer(a1, a2, a3, a4, a5)
    -- Line: 205
    -- types: a1: table, a2: table, a3: number, a4: number, a5: number
    local v1, v2
    local v3 = a3
        / (math.max((math.abs(a4)) - a1.steerBaseSpeed, 0) / a1.steerSpeedFalloff
            + 1)
    local v4 = 0

    if v3 ~= 0 then
        v1 = math.sign(v3)
        v2 = a1.minTurnRadius / math.max(math.abs(v3), 0.001)
        local v5 = a2.ackConvZ - a2.localOffset.Z
        v4 = -v1 * math.atan2(v5, v2 - a2.localOffset.X * v1)
    end

    v3 = v4 - a2.currentSteer
    v1 = false

    if (math.sign(v4)) ~= math.sign(a2.currentSteer) then
        v1 = a2.currentSteer ~= 0
    end

    local steerReturn = if not (v1 or (math.abs(v4)) < math.abs(a2.currentSteer)) then
        a1.steerSpeed
    else
        a1.steerReturn
    v2 = steerReturn * a5

    if math.abs(v3) <= v2 then
        a2.currentSteer = v4
        return
    end

    if not v1 then
        a2.currentSteer = a2.currentSteer + math.sign(v3) * v2
        return
    end

    if math.abs(a2.currentSteer) <= v2 then
        a2.currentSteer = 0
        return
    end

    a2.currentSteer = a2.currentSteer - math.sign(a2.currentSteer) * v2
end

local function stepVehicle(a1, a2) -- Line: 236; upvalues: updateAckermannSteer (val); types: a1: table, a2: number
    local body = a1.body

    if body and body:IsA("BasePart") and body:IsDescendantOf(workspace) then
        local Position, v1, v2, v3, v4, v5, v6
        local CFrame_2 = body.CFrame
        local UpVector = CFrame_2.UpVector
        local LookVector = CFrame_2.LookVector
        local Attribute = body:GetAttribute("SyncVel") or body.AssemblyLinearVelocity
        local suspMax = a1.suspMax
        local wheels = a1.wheels
        local Attribute_2 = body:GetAttribute("SyncAngVel") or body.AssemblyAngularVelocity
        local v7 = Attribute_2:Dot(UpVector)
        local v8 = Attribute:Dot(LookVector)
        local v9 = 0

        if 2 < (math.abs(v8)) then
            v9 = math.clamp(-v7 * a1.minTurnRadius / v8, -1, 1)
        end

        local v10 = 0
        local v11 = 0
        local v12 = 0
        local v13 = 0
        local v14, v15 = a1, a2

        for i, v in ipairs(wheels) do
            if not v.fixedWheel then
                v7 = CFrame_2 * v.localOffset
                v1 = suspMax + v.radius
                v2 = v7 + UpVector * v1
                v3 = v1 * 2
                v4 = workspace:Raycast(v2, -UpVector * v3, v14.rayParams)
                v5 = if not v4 then
                    suspMax
                else
                    math.clamp(v4.Distance - v.radius - v1, 0, suspMax)

                if not (v.currentLen < v5) then
                    v.currentLen = v5
                else
                    v6 = v.currentLen + v14.droopSpeed * v15
                    v.currentLen = math.min(v5, v6)
                end

                v5 = ((Attribute + Attribute_2:Cross(v7 - body.Position)):Dot(LookVector))
                    / v.radius
                v.spinAngle = v.spinAngle - v5 * v15

                if v.steerMode == "Ackermann" then
                    updateAckermannSteer(v14, v, v9, v8, v15)
                end

                if v.steerMode == "Tank" then
                    if not (v.side < 0) then
                        v12 = v12 + v.spinAngle
                        v13 = v13 + 1
                    else
                        v10 = v10 + v.spinAngle
                        v11 = v11 + 1
                    end
                end
            end
        end

        v9 = if not (v11 > 0) then 0 else v10 / v11
        v10 = if not (v13 > 0) then 0 else v12 / v13

        if v11 > 0 then
            v12 = 0

            for i2, i3 in ipairs(wheels) do
                if i3.steerMode == "Tank" and not i3.fixedWheel and i3.side < 0 then
                    v12 = v12 + i3.radius
                end
            end

            v12 = v12 / v11
            v8 = (v9 - v14._lastTankSpinLeft) / v15
            v14._lastTankSpinLeft = v9

            body:SetAttribute("TrackSpeedLeft", v8 * v12)
        end

        if v13 > 0 then
            local v16 = 0

            for i4, j in ipairs(wheels) do
                if j.steerMode == "Tank" and not j.fixedWheel and 0 <= j.side then
                    v16 = v16 + j.radius
                end
            end

            v16 = v16 / v13
            local v17 = (v10 - v14._lastTankSpinRight) / v15
            v14._lastTankSpinRight = v10

            body:SetAttribute("TrackSpeedRight", v17 * v16)
        end

        for i5, k in ipairs(wheels) do
            if k.fixedWheel then
                v1 = 0
                v2 = 0

                if k.steerMode == "Tank" then
                    for i6, n in ipairs(wheels) do
                        if n.steerMode == "Tank" and not n.fixedWheel then
                            if not (n.side < 0) then
                                v2 = v2 + n.radius
                            else
                                v1 = v1 + n.radius
                            end
                        end
                    end

                    if not (k.side < 0) then
                        if 0 <= k.side and v13 > 0 then
                            k.spinAngle = v10 * (v2 / v13 / k.radius)
                        end
                    elseif v11 > 0 then
                        k.spinAngle = v9 * (v1 / v11 / k.radius)
                    elseif 0 <= k.side and v13 > 0 then
                        k.spinAngle = v10 * (v2 / v13 / k.radius)
                    end
                end
            elseif k.steerMode == "Tank" then
                if not (k.side < 0) then
                    k.spinAngle = v10
                else
                    k.spinAngle = v9
                end
            end

            Position = if not k.fixedWheel then
                k.localOffset - Vector3.new(0, k.currentLen, 0)
            else
                k.restC0.Position
            v2 = (CFrame.new(Position)) * CFrame.Angles(0, k.currentSteer, 0)
                * CFrame.Angles(k.spinAngle, 0, 0)
            k.visualC0 = v2 * k.restRotation
        end

        return true
    end

    return false
end

local function snapWheelsToRest(a1) -- Line: 368; types: a1: table
    for i, v in ipairs(a1.wheels) do
        v.visualC0 = v.restC0
    end

    if a1.isBot and a1.body and a1.body.Parent then
        a1.body:SetAttribute("TrackSpeedLeft", 0)
        a1.body:SetAttribute("TrackSpeedRight", 0)
    end
end

local function snapAllWheelsToRest() -- Line: 379; upvalues: u76 (val), snapWheelsToRest (val)
    for k, v in pairs(u76) do
        snapWheelsToRest(v)
    end
end

local function stepVehicleLight(a1, a2)
    -- Line: 388
    -- upvalues: updateAckermannSteer (val)
    -- types: a1: table, a2: number
    local body = a1.body

    if body and body:IsA("BasePart") and body:IsDescendantOf(workspace) then
        local Position_2, v1, v2, v3, v4, v5, v6
        local CFrame_2 = body.CFrame
        local UpVector = CFrame_2.UpVector
        local LookVector = CFrame_2.LookVector
        local Position = body.Position
        local Attribute = body:GetAttribute("SyncVel") or body.AssemblyLinearVelocity
        local Attribute_2 = body:GetAttribute("SyncAngVel") or body.AssemblyAngularVelocity
        local v7 = Attribute:Dot(LookVector)
        local v8 = 0

        if 2 < (math.abs(v7)) then
            v8 = math.clamp(-Attribute_2:Dot(UpVector) * a1.minTurnRadius / v7, -1, 1)
        end

        local suspMax = a1.suspMax
        local springFreeLen = a1.springFreeLen
        local v9 = math.min(a2 * 8, 1)
        a1._lightRayClock = (a1._lightRayClock or 0) + a2
        local _lightRayClock = a1._lightRayClock
        local v10 = 0
        local v11 = 0
        local v12 = 0
        local v13 = 0
        local v14 = 0
        local v15 = 0
        local v16, v17 = a1, a2

        for i, v in ipairs(a1.wheels) do
            v1 = CFrame_2 * v.localOffset
            v3 = (Attribute + Attribute_2:Cross(v1 - Position)):Dot(LookVector)
            v.spinAngle = v.spinAngle - v3 / v.radius * v17

            if not v.fixedWheel then
                if v._lightRayDue == nil then
                    v._lightRayDue = _lightRayClock + math.random() * 0.1
                end

                if v._lightRayDue <= _lightRayClock then
                    v3 = suspMax + v.radius
                    v2 = v1 + UpVector * v3
                    v4 = v3 * 2
                    v5 = workspace:Raycast(v2, -UpVector * v4, v16.rayParams)
                    v6 = if not v5 then
                        springFreeLen
                    else
                        math.clamp(v5.Distance - v.radius - v3, 0, suspMax)
                    v._lightTargetLen = v6
                    v._lightRayDue = _lightRayClock + 0.1
                end

                v.currentLen = v.currentLen
                    + ((v._lightTargetLen or springFreeLen) - v.currentLen) * v9

                if v.steerMode == "Ackermann" then
                    updateAckermannSteer(v16, v, v8, v7, v17)
                end
            end

            if v.steerMode == "Tank" and not v.fixedWheel then
                if not (v.side < 0) then
                    v13 = v13 + v.spinAngle
                    v15 = v15 + v.radius
                    v14 = v14 + 1
                else
                    v10 = v10 + v.spinAngle
                    v12 = v12 + v.radius
                    v11 = v11 + 1
                end
            end
        end

        local v18 = if not (v11 > 0) then 0 else v10 / v11
        v10 = if not (v14 > 0) then 0 else v13 / v14

        if v11 > 0 then
            v13 = v12 / v11
            v9 = (v18 - v16._lastTankSpinLeft) / v17
            v16._lastTankSpinLeft = v18

            body:SetAttribute("TrackSpeedLeft", v9 * v13)
        end

        if v14 > 0 then
            local v19 = v15 / v14
            local v20 = (v10 - v16._lastTankSpinRight) / v17
            v16._lastTankSpinRight = v10

            body:SetAttribute("TrackSpeedRight", v20 * v19)
        end

        for i2, i3 in ipairs(v16.wheels) do
            if i3.steerMode == "Tank" then
                if not i3.fixedWheel then
                    v1 = if not (i3.side < 0) then v10 else v18
                    i3.spinAngle = v1
                elseif not (i3.side < 0) then
                    if 0 <= i3.side and v14 > 0 then
                        i3.spinAngle = v10 * (v15 / v14 / i3.radius)
                    end
                elseif v11 > 0 then
                    i3.spinAngle = v18 * (v12 / v11 / i3.radius)
                elseif 0 <= i3.side and v14 > 0 then
                    i3.spinAngle = v10 * (v15 / v14 / i3.radius)
                end
            end

            v8 = if i3.steerMode ~= "Tank" then 0 else if i3.fixedWheel then 0 else 0.25
            Position_2 = if not i3.fixedWheel then
                i3.localOffset - Vector3.new(0, i3.currentLen + v8, 0)
            else
                i3.restC0.Position
            v2 = (CFrame.new(Position_2)) * CFrame.Angles(0, i3.currentSteer, 0)
                * CFrame.Angles(i3.spinAngle, 0, 0)
            i3.visualC0 = v2 * i3.restRotation
        end

        return true
    end

    return false
end

local function stepVehicleSteerOnly(a1, a2)
    -- Line: 508
    -- upvalues: computeInferredSteer (val), updateAckermannSteer (val)
    -- types: a1: table, a2: number
    local body = a1.body

    if body and body:IsA("BasePart") and body:IsDescendantOf(workspace) then
        local v1, v2
        local CFrame_2 = body.CFrame
        local Position = body.Position
        local Attribute = body:GetAttribute("SyncVel") or body.AssemblyLinearVelocity
        local Attribute_2 = body:GetAttribute("SyncAngVel") or body.AssemblyAngularVelocity
        local LookVector = CFrame_2.LookVector
        local v3, v4 = computeInferredSteer(a1, body)

        for i, v in ipairs(a1.wheels) do
            if v.steerMode == "Ackermann" and not v.fixedWheel then
                updateAckermannSteer(a1, v, v3, v4, a2)

                v1 = (Attribute + Attribute_2:Cross(CFrame_2 * v.localOffset - Position)):Dot(LookVector)
                v.spinAngle = v.spinAngle - v1 / v.radius * a2
                v2 = (CFrame.new(v.restC0.Position))
                    * CFrame.Angles(0, v.currentSteer, 0)
                    * CFrame.Angles(v.spinAngle, 0, 0)
                v.visualC0 = v2 * v.restRotation
            end
        end

        return true
    end

    return false
end

local u86 = nil

if shared.RenderTracks then
    shared.RenderTracks.Changed:Connect(function() -- Line: 542; upvalues: u76 (val), snapWheelsToRest (val)
        if shared.RenderTracks.Value == false then
            for k, v in pairs(u76) do
                snapWheelsToRest(v)
            end
        end
    end)
end

if shared.HQTracks then
    shared.HQTracks.Changed:Connect(function() -- Line: 550; upvalues: u76 (val), snapWheelsToRest (val)
        if not shared.HQTracks.Value then
            if not shared.SpinWheels then
                for k, v in pairs(u76) do
                    snapWheelsToRest(v)
                end
            elseif not shared.SpinWheels.Value then
                for k2, i in pairs(u76) do
                    snapWheelsToRest(i)
                end
            end
        end
    end)
end

if shared.SpinWheels then
    shared.SpinWheels.Changed:Connect(function() -- Line: 558; upvalues: u76 (val), snapWheelsToRest (val)
        if not shared.SpinWheels.Value then
            if not shared.HQTracks then
                for k, v in pairs(u76) do
                    snapWheelsToRest(v)
                end
            elseif not shared.HQTracks.Value then
                for k2, i in pairs(u76) do
                    snapWheelsToRest(i)
                end
            end
        end
    end)
end

local function onVehicleAdded(a1)
    -- Line: 566
    -- upvalues: CrewRole (val), u86 (ref), setupVehicle (val), u76 (val)
    -- types: a1: userdata
    if not a1:IsA("Model") then
        return
    end

    if CrewRole.drives(a1) then
        u86 = a1
        return
    end

    task.defer(function() -- Line: 574; upvalues: a1 (val), setupVehicle (upval), u76 (upval)
        local v1
        local v2 = 0

        while v2 < 30 do
            if not a1:IsDescendantOf(workspace) then
                return
            end

            v1 = setupVehicle(a1)

            if v1 then
                u76[a1] = v1
                return
            end

            task.wait(0.5)

            v2 = v2 + 0.5
        end
    end)
end

local function onVehicleRemoved(a1)
    -- Line: 591
    -- upvalues: u76 (val), Suspension (val), u86 (ref)
    -- types: a1: userdata
    if a1:IsA("Model") then
        local v1 = u76[a1]

        if v1 then
            for i, v in ipairs(v1.wheels) do
                Suspension.releaseLocalWheel(v)
            end
        end

        u76[a1] = nil

        if a1 == u86 then
            u86 = nil
        end
    end
end

for i, v in ipairs(u16:GetChildren()) do
    onVehicleAdded(v)
end

u16.ChildAdded:Connect(onVehicleAdded)
u16.ChildRemoved:Connect(onVehicleRemoved)

;(LocalPlayer:GetAttributeChangedSignal("CrewRole")):Connect(function()
    -- Line: 613
    -- upvalues: u16 (val), CrewRole (val), u76 (val), onVehicleRemoved (val), u86 (ref), onVehicleAdded (val)
    local v1 = u16:FindFirstChild((CrewRole.chassisName()))

    if v1 and v1:IsA("Model") then
        if CrewRole.drives(v1) then
            if u76[v1] then
                onVehicleRemoved(v1)
            end

            u86 = v1

            return
        end

        if not u76[v1] then
            if u86 == v1 then
                u86 = nil
            end

            onVehicleAdded(v1)
        end
    end
end)

local u175 = {}
local u176 = {}
local u177 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 635
    -- upvalues: u76 (val), CrewWelds (val), Suspension (val), stepVehicle (val), stepVehicleLight (val)
    -- upvalues: stepVehicleSteerOnly (val)
    local body, v1
    local HQTracks = shared.HQTracks and shared.HQTracks.Value == true
    local v2 = false

    if shared.RenderTracks ~= nil then
        v2 = shared.RenderTracks.Value == false
    end

    local v3 = HQTracks and not v2
    local SpinWheels = shared.SpinWheels

    if SpinWheels then
        SpinWheels = false

        if shared.SpinWheels.Value == true then
            SpinWheels = not v3
        end
    end

    local v4 = a1

    for k, v in pairs(u76) do
        body = v.body

        if k:GetAttribute("CrewRig") then
            v1 = CrewWelds.get(k, false)

            if v1 then
                CrewWelds.stepGhost(v1, v4)
            end
        end

        if not body then
            for i, i2 in ipairs(v.wheels) do
                Suspension.releaseLocalWheel(i2)
            end

            u76[k] = nil
        elseif not body:IsA("BasePart") then
            for i3, j in ipairs(v.wheels) do
                Suspension.releaseLocalWheel(j)
            end

            u76[k] = nil
        elseif not body:IsDescendantOf(workspace) then
            for i4, k2 in ipairs(v.wheels) do
                Suspension.releaseLocalWheel(k2)
            end

            u76[k] = nil
        elseif v.onScreen ~= false then
            if v3 then
                stepVehicle(v, v4)
            elseif SpinWheels then
                stepVehicleLight(v, v4)
            elseif not v.isBot then
                stepVehicleSteerOnly(v, v4)
            end
        end
    end
end)

RunService:BindToRenderStep(
    "ReplicateWheelsPose",
    Enum.RenderPriority.First.Value + 1,
    function() -- Line: 671; upvalues: u175 (val), u176 (val), u177 (ref), u76 (val), TrackUtils (val)
        local CFrame_2, body, v1, visualC0
        table.clear(u175)
        table.clear(u176)

        local v2 = 0
        u177 = u177 + 1
        local v3 = 0

        for k, v in pairs(u76) do
            v3 = v3 + 1
            body = v.body

            if body and body:IsA("BasePart") and body:IsDescendantOf(workspace) then
                v1 = TrackUtils.onScreen(body)
                v.onScreen = v1

                if v1 then
                    CFrame_2 = body.CFrame

                    for i, i2 in ipairs(v.wheels) do
                        if i2.part.Parent then
                            v2 = v2 + 1
                            u175[v2] = i2.part
                            visualC0 = i2.visualC0 or i2.restC0
                            u176[v2] = CFrame_2 * visualC0
                        end
                    end
                elseif (u177 + v3) % 5 == 0 then
                    CFrame_2 = body.CFrame

                    for i3, j in ipairs(v.wheels) do
                        if j.part.Parent then
                            v2 = v2 + 1
                            u175[v2] = j.part
                            visualC0 = j.visualC0 or j.restC0
                            u176[v2] = CFrame_2 * visualC0
                        end
                    end
                end
            end
        end

        if v2 > 0 then
            workspace:BulkMoveTo(u175, u176, Enum.BulkMoveMode.FireCFrameChanged)
        end
    end
)