-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.TrackUtils
-- Decompile time: 36.60 ms

local u0 = {}
local RunService = game:GetService("RunService")
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = game.Players.LocalPlayer
local CrewRole = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("CrewRole"))
local sqrt = math.sqrt
local max = math.max
local u25 = {}
local u26 = {}
local u27 = {}
local u28 = {}
local u29 = false
local u30 = nil
local u31 = 0

local function flushBulkMove() -- Line: 19; upvalues: u25 (val), u26 (val)
    local v1 = #u25

    if v1 == 0 then
        return
    end

    pcall(workspace.BulkMoveTo, workspace, u25, u26, Enum.BulkMoveMode.FireCFrameChanged)

    for i = 1, v1 do
        u25[i] = nil
        u26[i] = nil
    end
end

local function runPipeline(a1) -- Line: 30; upvalues: u31 (ref), u29 (ref), u28 (ref), u27 (val), u25 (val), u26 (val)
    local result, success_2
    u31 = u31 + 1

    if u29 then
        u29 = false
        u28 = table.clone(u27)
    end

    for i, v in ipairs(u28) do
        if v.Connected then
            success_2, result = xpcall(v.fn, debug.traceback, a1)

            if not success_2 then
                task.spawn(error, result, 0)
            end
        end
    end

    local v1 = #u25

    if v1 == 0 then
        return
    end

    pcall(workspace.BulkMoveTo, workspace, u25, u26, Enum.BulkMoveMode.FireCFrameChanged)

    for i2 = 1, v1 do
        u25[i2] = nil
        u26[i2] = nil
    end
end

local function ensurePipeline() -- Line: 49; upvalues: u30 (ref), RunService (val), runPipeline (val)
    if not u30 then
        u30 = RunService.RenderStepped:Connect(runPipeline)
    end
end

local u38 = setmetatable(
    {},
    {__mode = "k"}
)
local u39 = nil

function u0.registerStep(a1)
    -- Line: 58
    -- upvalues: u27 (val), u29 (ref), u30 (ref), RunService (val), runPipeline (val), u39 (ref)
    local u1 = nil
    u1 = {
        Connected = true,
        fn = a1,
        Disconnect = function() -- Line: 63; upvalues: u1 (ref), u27 (upval), u29 (upval)
            if not u1.Connected then
                return
            end

            u1.Connected = false
            local v1 = table.find(u27, u1)

            if v1 then
                table.remove(u27, v1)

                u29 = true
            end
        end,
    }

    table.insert(u27, u1)

    u29 = true

    if not u30 then
        u30 = RunService.RenderStepped:Connect(runPipeline)
    end

    if u39 then
        u39.rec = u1
        u39 = nil
    end

    return u1
end

local function supersedeGate(a1, a2, a3) -- Line: 83; upvalues: u38 (val), u39 (ref)
    local v1 = u38[a1]

    if v1 then
        for i, v in ipairs(v1.connectTbl) do
            pcall(function() -- Line: 87; upvalues: v (val)
                v:Disconnect()
            end)
        end

        table.clear(v1.connectTbl)

        v1.gate.active = false

        if v1.gate.rec then
            v1.gate.rec:Disconnect()
        end

        local Tracks = a1:FindFirstChild("Tracks")

        if Tracks then
            for i2, i3 in ipairs(Tracks:GetDescendants()) do
                if i3:IsA("BasePart") then
                    i3:Destroy()
                end
            end
        end
    end

    u38[a1] = {gate = a2, connectTbl = a3}
    u39 = a2
end

function u0.queueBulkMove(a1, a2)
    -- Line: 109
    -- upvalues: u25 (val), u26 (val), u30 (ref), RunService (val), runPipeline (val)
    local v1 = #a1

    if v1 == 0 then
        return
    end

    local v2 = #u25

    for i = 1, v1 do
        u25[v2 + i] = a1[i]
        u26[v2 + i] = a2[i]
    end

    if not u30 then
        u30 = RunService.RenderStepped:Connect(runPipeline)
    end
end

function u0.pyTh(a1, a2) -- Line: 120; upvalues: sqrt (val)
    return (sqrt(a1 * a1 + a2 * a2))
end

function u0.revPyTh(a1, a2) -- Line: 124; upvalues: max (val), sqrt (val)
    return (sqrt((max(0, a1 * a1 - a2 * a2))))
end

function u0.createTrackPart(a1, a2, a3) -- Line: 129
    local v1 = game.ReplicatedStorage.VehicleModuleScripts.TrackLinks[a3.TrackLinkType.Value]:Clone()
    v1.Material = Enum.Material.Metal
    v1.Size = Vector3.new(a3.TrackWidth.Value, a3.TrackThickness.Value * 2, a3.TrackLinkLength.Value)
    v1.CollisionGroup = "1IGNORED"
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Color = a3.TrackColour.Value

    v1:SetAttribute("OriginalColor", v1.Color)

    v1.Transparency = 0
    v1.Parent = a1.Tracks[a2.Name]

    return v1
end

function u0.relPosAttach(a1, a2) -- Line: 146
    return a1.WorldCFrame:ToObjectSpace(a2.WorldCFrame).Position
end

function u0.trackSag(a1, a2, a3, a4, a5, a6, a7) -- Line: 150
    local v1 = a1[a3] - a1[a2]

    if v1 <= 0 then
        return 0
    end

    local v2 = (a4[a5] - a1[a2]) / v1

    return v1 * 0.2 * v2 * (1 - v2)
end

function u0.ReverseTable(a1) -- Line: 159
    local v1 = {}
    local v2 = #a1

    for i, v in ipairs(a1) do
        v1[v2 + 1 - i] = v
    end

    return v1
end

local function castSphere(a1, a2, a3, a4, a5) -- Line: 168
    local v1 = workspace:Spherecast(a1, a2 / 2, a3 * a4, a5)

    if v1 then
        return v1.Distance
    end

    return a4
end

function u0.wheelPosUpdate(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14) -- Line: 178
    local v1
    local Y = a2.Size.Y
    local v2 = a2.Size.Y + a14 * 2

    if a2.Name == "RearWheel" then
        v1 = a8 - a7 * a6 / (Y - a9) * 2
    elseif a2.Name ~= "FrontWheel" then
        v1 = a8 - a7 * a6 / Y * 2

        if a2:GetAttribute("WheelFollow") then
            local v3 = a3.CFrame * a5[a1]
            local Position = (v3 * (CFrame.new(0, a12, 0))).Position
            local v4 = -v3.UpVector
            local v5 = a12 + a13 + 0.2
            local v6 = workspace:Spherecast(Position, v2 / 2, v4 * v5, a11)
            local Distance = if not v6 then v5 else v6.Distance
            a2.Weld.C0 = a5[a1] * CFrame.new(0, a12 - Distance, 0)
                * CFrame.Angles(0, 1.5707963267948966, 0)
        end
    else
        v1 = a8 - a7 * a6 / (Y - a10) * 2
    end

    v2 = if a4 ~= "Left" then 1 else -1

    if a2:FindFirstChild("Weld") then
        a2.Weld.C1 = CFrame.Angles(0, 1.5707963267948966, v1 * v2)
    end

    return v1
end

function u0.onScreen(a1) -- Line: 204; upvalues: CurrentCamera (val), sqrt (val)
    local v1
    local Position = a1.Position
    local v2, v3 = CurrentCamera:WorldToViewportPoint(Position)

    if v3 then
        return true
    end

    local Z = v2.Z

    if Z <= 0 then
        v1 = CurrentCamera.CFrame.Position - Position
        return (v1:Dot(v1)) < 3600
    end

    local ViewportSize = CurrentCamera.ViewportSize
    v1 = 100 / sqrt(Z) / CurrentCamera.FieldOfView
    v3 = v2.X / ViewportSize.X
    local v4 = v2.Y / ViewportSize.Y
    local v5 = false

    if -v1 < v3 then
        v5 = false

        if v3 < 1 + v1 then
            v5 = false

            if -v1 < v4 then
                v5 = v4 < 1 + v1
            end
        end
    end

    return v5
end

function u0.getFrame() -- Line: 223; upvalues: u31 (ref)
    return u31
end

function u0.camDistance(a1) -- Line: 227; upvalues: CurrentCamera (val)
    return (CurrentCamera.CFrame.Position - a1.Position).Magnitude
end

function u0.LQorDestroyed(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 231
    a1.Rate = 0
    a2.Rate = 0
    a3.Rate = 0
    a4.Rate = 0

    for k, v in next, a5 do
        v.Rate = 0
    end

    if a8.Name == "Left" then
        if (a6:GetAttribute("Health")) <= 0 then
            a6.Transparency = 1
            return
        end

        a6.Transparency = 0

        return
    end

    if a8.Name == "Right" then
        if (a7:GetAttribute("Health")) <= 0 then
            a7.Transparency = 1
            return
        end

        a7.Transparency = 0
    end
end

function u0.OffScreen(a1, a2, a3, a4, a5, a6, a7) -- Line: 254
    a1.Rate = 0
    a2.Rate = 0
    a3.Rate = 0
    a4.Rate = 0

    for k, v in next, a5 do
        v.Rate = 0
    end
end

function u0.rotSpeed(a1, a2, a3, a4, a5, a6) -- Line: 265
    local v1 = 0

    if not a6:FindFirstChild("Wheel") then
        a5:Disconnect()
        return v1
    end

    for k, v in next, a4 do
        v1 = v1
            + v.CFrame:vectorToObjectSpace(v.AssemblyAngularVelocity).X * v.Size.Y
                / 2
    end

    return v1 / #a4
end

function u0.findWheelRef(a1, a2) -- Line: 279
    if a2 then
        for i, j in a1:GetChildren() do
            if j:IsA("BasePart") and j.Name == "Wheel" then
                return j
            end
        end
    end

    return a1:FindFirstChild("WheelFollow")
end

function u0.rotSpeedV5(a1, a2) -- Line: 290
    return a1:GetAttribute(if a2 ~= "Left" then "TrackSpeedRight" else "TrackSpeedLeft") or 0
end

function u0.makeActivityGate(a1, a2, a3, a4)
    -- Line: 295
    -- upvalues: CrewRole (val), supersedeGate (val), LocalPlayer (val)
    local u7 = CrewRole.drives(a1)
    local u8 = {
        active = false,
        isRenderingHQ = false,
        leftBroken = false,
        rightBroken = false,
        isLocal = u7,
    }

    supersedeGate(a1, u8, a4)

    local function isBroken(a1) -- Line: 301
        if not a1 then
            return false
        end

        local Attribute = a1:GetAttribute("Health")
        local v1 = false

        if Attribute ~= nil then
            v1 = Attribute <= 0
        end

        return v1
    end

    local function applyTrackTransparency(a1) -- Line: 307; upvalues: u8 (val)
        local v1

        if not a1 then
            return
        end

        if u8.isRenderingHQ then
            a1.Transparency = 1
            return
        end

        if a1 then
            local Attribute = a1:GetAttribute("Health")
            v1 = false

            if Attribute ~= nil then
                v1 = Attribute <= 0
            end
        else
            v1 = false
        end

        a1.Transparency = if not v1 then 0 else 1
    end

    local function refresh() -- Line: 316; upvalues: u8 (val), u7 (ref), a2 (val), a3 (val)
        local v1
        local Value = shared.HQTracks.Value
        local Value_2 = shared.RenderTracks.Value
        u8.active = u7 or Value and Value_2
        local v2 = Value and (u7 or Value_2)
        u8.isRenderingHQ = v2

        if a2 then
            local v3 = a2:GetAttribute("Health")
            v2 = false

            if v3 ~= nil then
                v2 = v3 <= 0
            end
        else
            v2 = false
        end

        u8.leftBroken = v2

        if a3 then
            local v4 = a3:GetAttribute("Health")
            v2 = false

            if v4 ~= nil then
                v2 = v4 <= 0
            end
        else
            v2 = false
        end

        u8.rightBroken = v2
        local v5 = a2

        if v5 then
            if not u8.isRenderingHQ then
                if v5 then
                    local Attribute = v5:GetAttribute("Health")
                    v1 = false

                    if Attribute ~= nil then
                        v1 = Attribute <= 0
                    end
                else
                    v1 = false
                end

                v5.Transparency = if not v1 then 0 else 1
            else
                v5.Transparency = 1
            end
        end

        v5 = a3

        if not v5 then
            return
        end

        if u8.isRenderingHQ then
            v5.Transparency = 1
            return
        end

        if v5 then
            local Attribute_2 = v5:GetAttribute("Health")
            v1 = false

            if Attribute_2 ~= nil then
                v1 = Attribute_2 <= 0
            end
        else
            v1 = false
        end

        v5.Transparency = if not v1 then 0 else 1
    end

    refresh()
    table.insert(a4, (shared.HQTracks.Changed:Connect(refresh)))
    table.insert(a4, (shared.RenderTracks.Changed:Connect(refresh)))

    table.insert(
        a4,
        ((LocalPlayer:GetAttributeChangedSignal("CrewRole")):Connect(function()
            -- Line: 330
            -- upvalues: u7 (ref), CrewRole (upval), a1 (val), u8 (val), refresh (val)
            u7 = CrewRole.drives(a1)
            u8.isLocal = u7

            refresh()
        end))
    )

    if a2 then
        table.insert(
            a4,
            ((a2:GetAttributeChangedSignal("Health")):Connect(function() -- Line: 336; upvalues: u8 (val), a2 (val)
                local v1, v2

                if a2 then
                    local Attribute = a2:GetAttribute("Health")
                    v1 = false

                    if Attribute ~= nil then
                        v1 = Attribute <= 0
                    end
                else
                    v1 = false
                end

                u8.leftBroken = v1
                local v3 = a2

                if not v3 then
                    return
                end

                if u8.isRenderingHQ then
                    v3.Transparency = 1
                    return
                end

                if v3 then
                    local Attribute_2 = v3:GetAttribute("Health")
                    v2 = false

                    if Attribute_2 ~= nil then
                        v2 = Attribute_2 <= 0
                    end
                else
                    v2 = false
                end

                v3.Transparency = if not v2 then 0 else 1
            end))
        )
    end

    if a3 then
        table.insert(
            a4,
            ((a3:GetAttributeChangedSignal("Health")):Connect(function() -- Line: 342; upvalues: u8 (val), a3 (val)
                local v1, v2

                if a3 then
                    local Attribute = a3:GetAttribute("Health")
                    v1 = false

                    if Attribute ~= nil then
                        v1 = Attribute <= 0
                    end
                else
                    v1 = false
                end

                u8.rightBroken = v1
                local v3 = a3

                if not v3 then
                    return
                end

                if u8.isRenderingHQ then
                    v3.Transparency = 1
                    return
                end

                if v3 then
                    local Attribute_2 = v3:GetAttribute("Health")
                    v2 = false

                    if Attribute_2 ~= nil then
                        v2 = Attribute_2 <= 0
                    end
                else
                    v2 = false
                end

                v3.Transparency = if not v2 then 0 else 1
            end))
        )
    end

    return u8
end

function u0.ensureWheelsVisible(a1) -- Line: 351
    for k, v in next, a1 do
        if v:GetAttribute("OrigTransp") ~= 1 then
            v.Transparency = 0
        end
    end
end

function u0.QualityHandler(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 359; upvalues: LocalPlayer (val), u0 (val)
    local Attribute, Name

    if not shared.RenderTracks.Value then
        Name = a1.Name
        Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

        if Name == Attribute and shared.HQTracks.Value == true then
            for i = 1, a2 do
                table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                table.insert(a6, a7 * (i - 1) / (a2 - 1))
            end
        end
    elseif shared.HQTracks.Value == true then
        for j = 1, a2 do
            table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
            table.insert(a6, a7 * (j - 1) / (a2 - 1))
        end
    else
        Name = a1.Name
        Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

        if Name == Attribute and shared.HQTracks.Value == true then
            for k = 1, a2 do
                table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                table.insert(a6, a7 * (k - 1) / (a2 - 1))
            end
        end
    end

    table.insert(
        a8,
        (shared.HQTracks.Changed:Connect(function(a1_2)
            -- Line: 369
            -- upvalues: a5 (val), a6 (val), a1 (val), LocalPlayer (upval), a2 (val), u0 (upval), a3 (val), a4 (val)
            -- upvalues: a7 (val)
            for k, v in next, a5 do
                v:Destroy()

                a5[k] = nil
            end

            for k2, i in next, a6 do
                a6[k2] = nil
            end

            if shared.RenderTracks.Value and shared.HQTracks.Value == true then
                local Name = a1.Name
                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                    or "Chassis" .. LocalPlayer.Name

                if Name ~= Attribute then
                    for j = 1, a2 do
                        table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                        table.insert(a6, a7 * (j - 1) / (a2 - 1))
                    end
                end
            end
        end))
    )

    table.insert(
        a8,
        (shared.RenderTracks.Changed:Connect(function(a1_2)
            -- Line: 387
            -- upvalues: a1 (val), LocalPlayer (upval), a5 (val), a6 (val), a2 (val), u0 (upval), a3 (val), a4 (val)
            -- upvalues: a7 (val)
            local Name = a1.Name
            local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

            if Name ~= Attribute then
                for k, v in next, a5 do
                    v:Destroy()

                    a5[k] = nil
                end

                for k2, i in next, a6 do
                    a6[k2] = nil
                end

                if a1_2 then
                    for j = 1, a2 do
                        table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                        table.insert(a6, a7 * (j - 1) / (a2 - 1))
                    end
                end
            end
        end))
    )
end

return u0