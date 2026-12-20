-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarDisplay
-- Decompile time: 33.41 ms

local v1 = {}
local RunService = game:GetService("RunService")
local RadarCore = require(script.Parent.RadarCore)
local LocalPlayer = game.Players.LocalPlayer
local STUDS_PER_M = RadarCore.STUDS_PER_M

local function makeVelHistory() -- Line: 12
    return {head = 0, count = 0, samples = {}}
end

local function pushSample(a1, a2, a3) -- Line: 16
    a1.head = a1.head % 5 + 1
    a1.samples[a1.head] = {vel = a2, t = a3}
    a1.count = math.min(a1.count + 1, 5)
end

local function estimateAccel(a1) -- Line: 22
    if a1.count < 2 then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a1.samples[a1.head]
    local v2 = a1.samples[(a1.head - a1.count + 5) % 5 + 1]
    local v3 = v1.t - v2.t

    if v3 <= 0 then
        return (Vector3.new(0, 0, 0))
    end

    return (v1.vel - v2.vel) / v3
end

local function medianOf(a1) -- Line: 32
    table.sort(a1)

    local v1 = #a1

    if v1 % 2 == 1 then
        return a1[(v1 + 1) / 2]
    end

    return (a1[v1 / 2] + a1[v1 / 2 + 1]) / 2
end

local function medianVel(a1) -- Line: 41
    local v1

    if a1.count == 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v2 = {}
    local v3 = {}
    local v4 = {}
    local count = a1.count

    for i = 1, count do
        v1 = a1.samples[(a1.head - i + 5) % 5 + 1]
        table.insert(v2, v1.vel.X)
        table.insert(v3, v1.vel.Y)
        table.insert(v4, v1.vel.Z)
    end

    table.sort(v2)

    local v5 = #v2
    local v6 = if v5 % 2 ~= 1 then
        (v2[v5 / 2] + v2[v5 / 2 + 1]) / 2
    else
        v2[(v5 + 1) / 2]

    table.sort(v3)

    local v7 = #v3
    v5 = if v7 % 2 ~= 1 then (v3[v7 / 2] + v3[v7 / 2 + 1]) / 2 else v3[(v7 + 1) / 2]

    table.sort(v4)

    v1 = #v4

    return (Vector3.new(v6, v5, if v1 % 2 ~= 1 then (v4[v1 / 2] + v4[v1 / 2 + 1]) / 2 else v4[(v1 + 1) / 2]))
end

local function solveLeadPos(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 56
    local Magnitude
    local v1 = a2 - a1
    local v2 = v1.Magnitude / a7
    local v3 = Vector3.new(0, -a8, 0)

    for i = 1, a9 or 8 do
        Magnitude = (v1 + a3 * v2 + 0.5 * a4 * v2 * v2 - (a5 * v2 + 0.5 * a6 * v2 * v2) - v3 * 0.5 * v2 * v2).Magnitude

        if Magnitude < 0.001 then
            break
        end

        v2 = Magnitude / a7
    end

    return a1
        + (v1 + a3 * v2 + 0.5 * a4 * v2 * v2
            - (a5 * v2 + 0.5 * a6 * v2 * v2)
            - v3 * 0.5 * v2 * v2), v2
end

local function solveLagPos(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 75; upvalues: solveLeadPos (val)
    local v1, v2 = solveLeadPos(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    local Magnitude = (v1 - a1).Magnitude
    v1 = a2 - a1
    local Magnitude_2 = v1.Magnitude

    if Magnitude_2 < 0.001 then
        return a1, v2
    end

    return a1 + v1 * math.clamp(1 - Magnitude / Magnitude_2, 0, 1), v2
end

local function makeLabel(a1, a2, a3) -- Line: 85
    local v1 = Instance.new("TextLabel", a1)
    v1.BackgroundTransparency = 1
    v1.TextColor3 = a2
    v1.Font = Enum.Font.Gotham
    v1.Position = UDim2.new(0.99, 0, a3, 0)
    v1.Size = UDim2.new(1, 0, 0.33, 0)
    v1.TextSize = 15
    v1.TextXAlignment = Enum.TextXAlignment.Left

    return v1
end

local function makeAimCircleBillboard(a1) -- Line: 97
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "AimCircleAttach"
    Attachment.Parent = workspace.Terrain
    local v1 = Instance.new("BillboardGui", Attachment)
    v1.Name = "AimCircleBillboard"
    v1.Adornee = Attachment
    v1.AlwaysOnTop = true
    v1.LightInfluence = 0
    v1.Size = UDim2.new(0.4, 20, 0.4, 20)
    v1.StudsOffsetWorldSpace = Vector3.new(0, 0, 0)
    v1.Enabled = false
    local v2 = Instance.new("Frame", v1)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Position = UDim2.fromScale(0.5, 0.5)
    v2.Size = UDim2.fromScale(1, 1)
    v2.BackgroundTransparency = 1
    v2.BorderSizePixel = 0
    local v3 = Instance.new("UICorner", v2)
    v3.CornerRadius = UDim.new(1, 0)
    v3 = Instance.new("UIStroke", v2)
    v3.Color = a1
    v3.Thickness = 3

    return Attachment, v1
end

function v1.createRadarGui() -- Line: 128; upvalues: LocalPlayer (val)
    local v1 = script.Parent.Parent.PPI:Clone()
    v1:AddTag("dronehide")

    v1.Parent = LocalPlayer.PlayerGui.ViewPort

    return v1
end

function v1.createTrackGui(a1, a2, a3, a4)
    -- Line: 135
    -- upvalues: RadarCore (val), makeLabel (val), makeAimCircleBillboard (val), RunService (val), STUDS_PER_M (val)
    -- upvalues: solveLeadPos (val), solveLagPos (val), medianVel (val)
    local u184, u93
    local CollectionService = game:GetService("CollectionService")
    local u15 = a1:IsA("BasePart")

    if u15 then
        u15 = a1.Name == "Chaff"
    end

    local v1 = a1:IsA("BasePart") and CollectionService:HasTag(a1, RadarCore.MISSILE_TAG)
    local u49 = if u15 or v1 or not a1:IsA("Model") then
        a1
    else
        a1:FindFirstChild("HullNode")
            or a1.PrimaryPart or a1:FindFirstChildWhichIsA("BasePart", true)

    if not u49 then
        return nil, nil, nil, nil
    end

    local function getBallisticValues() -- Line: 152; upvalues: a2 (val)
        local ObjectValue = a2:FindFirstChildWhichIsA("ObjectValue")
        local Value = ObjectValue and ObjectValue.Value

        if Value then
            local v1 = Value:FindFirstChild("BulletGravity")
            local ShellSpeed = Value:FindFirstChild("ShellSpeed")

            if v1 and ShellSpeed then
                return v1.Value, ShellSpeed.Value
            end
        end

        return shared.BulletGravity, shared.ShellSpeed
    end

    local TrAttach = u49:FindFirstChild("TrAttach")

    if TrAttach then
        TrAttach:Destroy()
    end

    local AimCircleAttach = workspace.Terrain:FindFirstChild("AimCircleAttach")

    if AimCircleAttach then
        AimCircleAttach:Destroy()
    end

    if not u15 then
        u93 = Color3.fromRGB(0, 255, 0)
    else
        u93 = Color3.fromRGB(255, 200, 0)

        if not u93 then
            u93 = Color3.fromRGB(0, 255, 0)
        end
    end

    local u101 = Instance.new("Attachment", u49)
    u101.Name = "TrAttach"

    if not u15 and not v1 and u49:FindFirstChild("heyo") then
        u101.Position = u49.heyo.Position
    end

    v1 = Instance.new("BillboardGui", u101)
    v1.Name = "TrackSquare"
    v1.Adornee = u101
    v1.AlwaysOnTop = true
    v1.Brightness = 1
    v1.LightInfluence = 0
    v1.Size = UDim2.new(5, 20, 5, 20)
    local v2 = Instance.new("Frame", v1)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Position = UDim2.new(0.5, 0, 0.5, 0)
    v2.Size = UDim2.new(1, 0, 1, 0)
    v2.BorderSizePixel = 0
    v2.BackgroundTransparency = 1
    local u159 = Instance.new("UIStroke", v2)
    u159.Color = u93
    u159.Thickness = 5
    local u168 = makeLabel(v1, u93, 0)
    local u173 = makeLabel(v1, u93, 0.33)

    if u15 then
        u184 = nil
    else
        u184 = makeLabel(v1, Color3.fromRGB(255, 200, 0), 0.66)

        if not u184 then
            u184 = nil
        end
    end

    local u189, u190 = makeAimCircleBillboard(u93)
    local u203 = a2:FindFirstChild("TrackGyro") ~= nil
    local u204 = nil

    task.defer(function() -- Line: 202; upvalues: u204 (ref), u101 (val)
        u204 = u101.CFrame
    end)

    local u211 = {head = 0, count = 0, samples = {}}
    local u213 = {head = 0, count = 0, samples = {}}
    local u215 = false
    local u217 = os.clock()
    local u218 = 0
    local u219 = nil

    local function cleanup() -- Line: 215; upvalues: u215 (ref), a1 (val), u190 (val), u189 (val), u101 (val)
        if u215 then
            return
        end

        u215 = true

        if shared.notchedTarget == a1 then
            shared.notchedTarget = nil
        end

        u190.Enabled = false

        if u189.Parent then
            u189:Destroy()
        end

        if u101.Parent then
            u101:Destroy()
        end
    end

    local u233 = nil
    u233 = RunService.Heartbeat:Connect(function()
        -- Line: 227
        -- upvalues: u215 (ref), a1 (val), u190 (val), u189 (val), u101 (val), u233 (ref), u15 (val), u49 (ref)
        -- upvalues: a2 (val), u211 (val), u213 (val), STUDS_PER_M (upval), solveLeadPos (upval), solveLagPos (upval)
        -- upvalues: medianVel (upval), a4 (val), u168 (val), u173 (val), u93 (val), u159 (val), u217 (ref), u219 (ref)
        -- upvalues: u218 (ref), u184 (val), u204 (ref), u203 (val)
        local v1

        if not shared.isTracking then
            if not u215 then
                u215 = true

                if shared.notchedTarget == a1 then
                    shared.notchedTarget = nil
                end

                u190.Enabled = false

                if u189.Parent then
                    u189:Destroy()
                end

                if u101.Parent then
                    u101:Destroy()
                end
            end

            u233:Disconnect()

            return
        end

        if not u15 then
            local v2 = true

            if workspace.Vehicles:FindFirstChild(a1.Name) == nil then
                v2 = a1:IsDescendantOf(workspace.Drones)
                    or a1:IsDescendantOf(workspace.Projectiles)
            end

            v1 = v2
        else
            v1 = a1.Parent ~= nil
        end

        if u49:FindFirstChild("TrAttach") and v1 and not ((a2:GetAttribute("Health")) <= 0) then
            local Children, Children_2, Value_2, Value_3, _next, v3, v4, v5, v6
            v1 = os.clock()
            local AssemblyLinearVelocity = u49.AssemblyLinearVelocity
            local AssemblyLinearVelocity_2 = a2.AssemblyLinearVelocity
            u211.head = u211.head % 5 + 1
            u211.samples[u211.head] = {vel = AssemblyLinearVelocity, t = v1}
            u211.count = math.min(u211.count + 1, 5)
            u213.head = u213.head % 5 + 1
            local v7 = {vel = AssemblyLinearVelocity_2, t = v1}
            u213.samples[u213.head] = v7
            u213.count = math.min(u213.count + 1, 5)

            if not (u211.count < 2) then
                local v8 = u211.samples[u211.head]
                v6 = u211.samples[(u211.head - u211.count + 5) % 5 + 1]
                v7 = v8.t - v6.t
                v4 = if not (v7 <= 0) then
                    (v8.vel - v6.vel) / v7
                else
                    Vector3.new(0, 0, 0)
            else
                v4 = Vector3.new(0, 0, 0)
            end

            if not (u213.count < 2) then
                v7 = u213.samples[u213.head]
                local v9 = u213.samples[(u213.head - u213.count + 5) % 5 + 1]
                v6 = v7.t - v9.t
                v5 = if not (v6 <= 0) then
                    (v7.vel - v9.vel) / v6
                else
                    Vector3.new(0, 0, 0)
            else
                v5 = Vector3.new(0, 0, 0)
            end

            local ObjectValue = a2:FindFirstChildWhichIsA("ObjectValue")
            local Value = ObjectValue and ObjectValue.Value

            if not Value then
                Value_2 = shared.BulletGravity
                Value_3 = shared.ShellSpeed
            else
                v6 = Value:FindFirstChild("BulletGravity")
                local ShellSpeed = Value:FindFirstChild("ShellSpeed")

                if not v6 or not ShellSpeed then
                    Value_2 = shared.BulletGravity
                    Value_3 = shared.ShellSpeed
                else
                    Value_2 = v6.Value
                    Value_3 = ShellSpeed.Value
                end
            end

            v6 = Value_3 and Value_2 and Value_3 * STUDS_PER_M or nil
            v7 = u101.WorldPosition - a2.Position
            local Magnitude = v7.Magnitude

            if u15 then
                u168.Text = "  CHAFF"
                u173.Text = "  d: "
                    .. (string.format("%03d", (math.floor(Magnitude / STUDS_PER_M + 0.5))))
                        .. "m"
                u190.Enabled = false

                if u204 then
                    if u219 then
                        u101.WorldCFrame = CFrame.new(u219)
                    elseif not shared.jammereffect or not (0 < shared.jammereffect) then
                        u101.CFrame = u204
                    else
                        u101.CFrame = u204 * CFrame.new(shared.jammereffect * 1000, -1000, 0)
                    end

                    shared.trackedTargetOffset = u101.WorldPosition
                    shared.trackedTargetOffsetFor = shared.trackedTarget
                end

                if u203 and not a2:FindFirstChild("SpinMotor") then
                    a2.TrackGyro.CFrame = CFrame.new(a2.Position, u101.WorldPosition)
                    _next = next
                    Children, Children_2 = a2:GetChildren()

                    for k, v in _next, Children, Children_2 do
                        if v:IsA("HingeConstraint") then
                            v.ActuatorType = Enum.ActuatorType.None
                        end
                    end
                end

                return
            end

            local v10 = nil

            if v6 then
                v10 = (solveLeadPos or solveLagPos)(a2.Position, u101.WorldPosition, AssemblyLinearVelocity, v4, AssemblyLinearVelocity_2, v5, v6, Value_2, 8)
            end

            local v11 = medianVel(u211)
            local v12 = -v7.Unit:Dot(v11 - (medianVel(u213)))
            local v13 = a4.calculateCombinedRCS(a1, a2.Position)
            local v14 = v12 / STUDS_PER_M
            v12 = a2:GetAttribute("NotchClosingSpeedTolerance") or 3
            local v15 = a2:GetAttribute("NotchMinTargetSpeed") or 1
            local v16 = false

            if math.abs(v14) < v12 then
                v16 = v15 < v11.Magnitude / STUDS_PER_M
            end

            u168.Text = "  d: "
                .. (string.format("%03d", (math.floor(Magnitude / STUDS_PER_M + 0.5)))) .. "m"
            u173.Text = "  Δv: " .. (string.format("%03d", (math.floor(v14 + 0.5)))) .. "m/s"
            u173.TextColor3 = u93
            u159.Color = u93
            v15 = v1 - u217
            u217 = v1

            if not v16 then
                u218 = 0
                u219 = nil

                if shared.notchedTarget == a1 then
                    shared.notchedTarget = nil
                end

                u159.Transparency = 0

                if u184 then
                    u184.Text = "  RCS: " .. (string.format("%.1f", v13)) .. "m²"
                    v3 = v13 < 15 and Color3.fromRGB(255, 100, 100)
                        or v13 < 30 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(0, 255, 0)
                    u184.TextColor3 = v3
                end

                if not v10 then
                    u190.Enabled = false
                else
                    u189.WorldPosition = v10
                    u190.Enabled = true
                end

                if u204 then
                    if u219 then
                        u101.WorldCFrame = CFrame.new(u219)
                    elseif not shared.jammereffect or not (0 < shared.jammereffect) then
                        u101.CFrame = u204
                    else
                        u101.CFrame = u204 * CFrame.new(shared.jammereffect * 1000, -1000, 0)
                    end

                    shared.trackedTargetOffset = u101.WorldPosition
                    shared.trackedTargetOffsetFor = shared.trackedTarget
                end

                if u203 and not a2:FindFirstChild("SpinMotor") then
                    a2.TrackGyro.CFrame = CFrame.new(a2.Position, u101.WorldPosition)
                    _next = next
                    Children, Children_2 = a2:GetChildren()

                    for k2, i in _next, Children, Children_2 do
                        if i:IsA("HingeConstraint") then
                            i.ActuatorType = Enum.ActuatorType.None
                        end
                    end
                end

                return
            end

            if not u219 then
                u219 = u101.WorldPosition
            end

            shared.notchedTarget = a1
            u218 = u218 + v15
            u159.Transparency = if math.floor(v1 * 2 * 2) % 2 ~= 0 then 0.85 else 0

            if u218 >= 1 then
                shared.isTracking = false
                shared.trackedTarget = nil
                shared.notchedTarget = nil

                if not u215 then
                    u215 = true

                    if shared.notchedTarget == a1 then
                        shared.notchedTarget = nil
                    end

                    u190.Enabled = false

                    if u189.Parent then
                        u189:Destroy()
                    end

                    if u101.Parent then
                        u101:Destroy()
                    end
                end

                u233:Disconnect()

                return
            end

            if u184 then
                u184.Text = "  RCS: " .. (string.format("%.1f", v13)) .. "m²"
                v3 = v13 < 15 and Color3.fromRGB(255, 100, 100)
                    or v13 < 30 and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(0, 255, 0)
                u184.TextColor3 = v3
            end

            if not v10 then
                u190.Enabled = false
            else
                u189.WorldPosition = v10
                u190.Enabled = true
            end

            if u204 then
                if u219 then
                    u101.WorldCFrame = CFrame.new(u219)
                elseif not shared.jammereffect or not (0 < shared.jammereffect) then
                    u101.CFrame = u204
                else
                    u101.CFrame = u204 * CFrame.new(shared.jammereffect * 1000, -1000, 0)
                end

                shared.trackedTargetOffset = u101.WorldPosition
                shared.trackedTargetOffsetFor = shared.trackedTarget
            end

            if u203 and not a2:FindFirstChild("SpinMotor") then
                a2.TrackGyro.CFrame = CFrame.new(a2.Position, u101.WorldPosition)
                _next = next
                Children, Children_2 = a2:GetChildren()

                for k3, j in _next, Children, Children_2 do
                    if j:IsA("HingeConstraint") then
                        j.ActuatorType = Enum.ActuatorType.None
                    end
                end
            end

            return
        end

        if not u215 then
            u215 = true

            if shared.notchedTarget == a1 then
                shared.notchedTarget = nil
            end

            u190.Enabled = false

            if u189.Parent then
                u189:Destroy()
            end

            if u101.Parent then
                u101:Destroy()
            end
        end

        u233:Disconnect()
    end)
    local v3 = u233

    return u101, nil, v3, u189
end

return v1