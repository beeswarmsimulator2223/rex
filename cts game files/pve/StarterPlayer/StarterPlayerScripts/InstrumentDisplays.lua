-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.InstrumentDisplays
-- Decompile time: 79.77 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local _workspace = workspace
local u14 = "Chassis" .. Players.LocalPlayer.Name

local function waitChild(a1, a2, a3) -- Line: 15
    return a1:FindFirstChild(a2) or a1:WaitForChild(a2, a3 or 8)
end

local u16 = {}
u16.Airspeed = {
    ownerOnly = false,
    interval = 0.06666666666666667,
    make = function(a1) -- Line: 24
        local SurfaceGui = a1:FindFirstChild("SurfaceGui") or a1:WaitForChild("SurfaceGui", 8)

        if not SurfaceGui then
            return
        end

        local Container = SurfaceGui:FindFirstChild("Container") or SurfaceGui:WaitForChild("Container", 8)

        if not Container then
            return
        end

        local u31 = Container:FindFirstChild("Value")

        if not u31 then
            u31 = Container:WaitForChild("Value", 8)
        end

        if not u31 then
            return
        end

        local u33 = nil

        return function() -- Line: 29; upvalues: u31 (val), a1 (val), u33 (ref)
            if not u31.Parent then
                return
            end

            local v1 = tostring((math.floor((math.abs((a1.AssemblyLinearVelocity:Dot(a1.CFrame.LookVector)))) * 0.28 * 1.94384)))

            if v1 ~= u33 then
                u31.Text = v1
                u33 = v1
            end
        end
    end,
}
u16.Altimeter = {
    ownerOnly = false,
    interval = 0.06666666666666667,
    make = function(a1) -- Line: 44
        local SurfaceGui = a1:FindFirstChild("SurfaceGui") or a1:WaitForChild("SurfaceGui", 8)

        if not SurfaceGui then
            return
        end

        local Container = SurfaceGui:FindFirstChild("Container") or SurfaceGui:WaitForChild("Container", 8)

        if not Container then
            return
        end

        local u31 = Container:FindFirstChild("Value")

        if not u31 then
            u31 = Container:WaitForChild("Value", 8)
        end

        if not u31 then
            return
        end

        local u33 = nil

        return function() -- Line: 49; upvalues: u31 (val), a1 (val), u33 (ref)
            if not u31.Parent then
                return
            end

            local v1 = tostring((math.floor(a1.Position.Y * 0.28 * 3.28084)))

            if v1 ~= u33 then
                u31.Text = v1
                u33 = v1
            end
        end
    end,
}
u16["Artificial Horizon"] = {
    ownerOnly = false,
    interval = 0,
    make = function(a1) -- Line: 63
        local SurfaceGui = a1:FindFirstChild("SurfaceGui") or a1:WaitForChild("SurfaceGui", 8)

        if not SurfaceGui then
            return
        end

        local Container = SurfaceGui:FindFirstChild("Container") or SurfaceGui:WaitForChild("Container", 8)

        if not Container then
            return
        end

        local u31 = Container:FindFirstChild("RotatingFrame")

        if not u31 then
            u31 = Container:WaitForChild("RotatingFrame", 8)
        end

        if not u31 then
            return
        end

        local Sky = u31:FindFirstChild("Sky")

        if not Sky then
            Sky = u31:WaitForChild("Sky", 8)
        end

        local Ground = u31:FindFirstChild("Ground")

        if not Ground then
            Ground = u31:WaitForChild("Ground", 8)
        end

        local HorizonLine = u31:FindFirstChild("HorizonLine")

        if not HorizonLine then
            HorizonLine = u31:WaitForChild("HorizonLine", 8)
        end

        if Sky and Ground and HorizonLine then
            return function() -- Line: 73; upvalues: u31 (val), a1 (val), Sky (val), Ground (val), HorizonLine (val)
                if not u31.Parent then
                    return
                end

                local CFrame = a1.CFrame
                local v1 = math.deg((math.asin((math.clamp(CFrame.LookVector.Y, -1, 1)))))
                u31.Rotation = (math.deg((math.atan2(CFrame.RightVector.Y, CFrame.UpVector.Y))))
                local v2 = v1 * 0.015
                Sky.Position = UDim2.new(0.5, 0, v2 + 0.5, 0)
                Ground.Position = UDim2.new(0.5, 0, v2 + 0.5, 0)
                HorizonLine.Position = UDim2.new(0.5, 0, v2 + 0.5, 0)
            end
        end
    end,
}
u16.Display1 = {
    ownerOnly = true,
    interval = 0,
    make = function(a1) -- Line: 90
        local SurfaceGui = a1:FindFirstChild("SurfaceGui") or a1:WaitForChild("SurfaceGui", 10)

        if not SurfaceGui then
            return
        end

        local Container = SurfaceGui:FindFirstChild("Container")

        if not Container then
            Container = SurfaceGui:WaitForChild("Container", 10)
        end

        if not Container then
            return
        end

        local u31 = Container:FindFirstChild("HorizonFrame")

        if not u31 then
            u31 = Container:WaitForChild("HorizonFrame", 8)
        end

        if not u31 then
            return
        end

        local Sky = u31:FindFirstChild("Sky")

        if not Sky then
            Sky = u31:WaitForChild("Sky", 8)
        end

        local Ground = u31:FindFirstChild("Ground")

        if not Ground then
            Ground = u31:WaitForChild("Ground", 8)
        end

        local HorizonLine = u31:FindFirstChild("HorizonLine")

        if not HorizonLine then
            HorizonLine = u31:WaitForChild("HorizonLine", 8)
        end

        local PitchLadder = u31:FindFirstChild("PitchLadder")

        if not PitchLadder then
            PitchLadder = u31:WaitForChild("PitchLadder", 8)
        end

        local AirspeedTapeFrame = Container:FindFirstChild("AirspeedTapeFrame")

        if not AirspeedTapeFrame then
            AirspeedTapeFrame = Container:WaitForChild("AirspeedTapeFrame", 8)
        end

        if not AirspeedTapeFrame then
            return
        end

        local AirspeedTape = AirspeedTapeFrame:FindFirstChild("AirspeedTape")

        if not AirspeedTape then
            AirspeedTape = AirspeedTapeFrame:WaitForChild("AirspeedTape", 8)
        end

        local AirspeedBox = AirspeedTapeFrame:FindFirstChild("AirspeedBox")
            or AirspeedTapeFrame:WaitForChild("AirspeedBox", 8)
        local AirspeedValue = AirspeedBox

        if AirspeedValue then
            AirspeedValue = AirspeedBox:FindFirstChild("AirspeedValue")

            if not AirspeedValue then
                AirspeedValue = AirspeedBox:WaitForChild("AirspeedValue", 8)
            end
        end

        local u129 = AirspeedTapeFrame:FindFirstChild("SpeedTrend")

        if not u129 then
            u129 = AirspeedTapeFrame:WaitForChild("SpeedTrend", 8)
        end

        local AltitudeTapeFrame = Container:FindFirstChild("AltitudeTapeFrame")

        if not AltitudeTapeFrame then
            AltitudeTapeFrame = Container:WaitForChild("AltitudeTapeFrame", 8)
        end

        if not AltitudeTapeFrame then
            return
        end

        local AltitudeTape = AltitudeTapeFrame:FindFirstChild("AltitudeTape")

        if not AltitudeTape then
            AltitudeTape = AltitudeTapeFrame:WaitForChild("AltitudeTape", 8)
        end

        local AltitudeBox = AltitudeTapeFrame:FindFirstChild("AltitudeBox")
            or AltitudeTapeFrame:WaitForChild("AltitudeBox", 8)
        local AltitudeValue = AltitudeBox

        if AltitudeValue then
            AltitudeValue = AltitudeBox:FindFirstChild("AltitudeValue")

            if not AltitudeValue then
                AltitudeValue = AltitudeBox:WaitForChild("AltitudeValue", 8)
            end
        end

        local u187 = AltitudeTapeFrame:FindFirstChild("AltTrend")

        if not u187 then
            u187 = AltitudeTapeFrame:WaitForChild("AltTrend", 8)
        end

        local ClimbRate = Container:FindFirstChild("ClimbRate") or Container:WaitForChild("ClimbRate", 8)
        local ClimbValue = ClimbRate

        if ClimbValue then
            ClimbValue = ClimbRate:FindFirstChild("ClimbValue")

            if not ClimbValue then
                ClimbValue = ClimbRate:WaitForChild("ClimbValue", 8)
            end
        end

        local v1 = Container:FindFirstChild("CompassFrame") or Container:WaitForChild("CompassFrame", 8)

        if not v1 then
            return
        end

        local CompassTape = v1:FindFirstChild("CompassTape")

        if not CompassTape then
            CompassTape = v1:WaitForChild("CompassTape", 8)
        end

        local HeadingBox = v1:FindFirstChild("HeadingBox") or v1:WaitForChild("HeadingBox", 8)
        local u258 = HeadingBox

        if u258 then
            u258 = HeadingBox:FindFirstChild("HeadingValue")

            if not u258 then
                u258 = HeadingBox:WaitForChild("HeadingValue", 8)
            end
        end

        if Sky
            and Ground
            and HorizonLine
            and PitchLadder
            and AirspeedTape
            and AirspeedValue
            and u129
            and AltitudeTape
            and AltitudeValue
            and u187
            and ClimbValue
            and CompassTape
            and u258 then
            local u407 = 0
            local u408 = 0
            local u410 = tick()
            local u411 = 0
            local u412 = 0
            local u413 = 0
            local Y = AirspeedTapeFrame.AbsoluteSize.Y
            local Y_2 = AltitudeTapeFrame.AbsoluteSize.Y

            ;(AirspeedTapeFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 138
                -- upvalues: Y (ref), AirspeedTapeFrame (val)
                Y = AirspeedTapeFrame.AbsoluteSize.Y
            end)

            ;(AltitudeTapeFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 141
                -- upvalues: Y_2 (ref), AltitudeTapeFrame (val)
                Y_2 = AltitudeTapeFrame.AbsoluteSize.Y
            end)

            local u453 = {}
            local u454 = {}

            local function acquireSpeedMark() -- Line: 146; upvalues: u453 (val), AirspeedTape (val)
                local v1 = table.remove(u453)

                if v1 then
                    v1.Visible = true
                    return v1
                end

                v1 = Instance.new("Frame")
                v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                v1.BorderSizePixel = 0
                v1.AnchorPoint = Vector2.new(1, 0.5)
                v1.ZIndex = 2
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Label"
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(0.65, 0, 0, 22)
                TextLabel.Position = UDim2.new(0, -55, 0, -11)
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextSize = 18
                TextLabel.Font = Enum.Font.GothamBold
                TextLabel.TextXAlignment = Enum.TextXAlignment.Right
                TextLabel.ZIndex = 2
                TextLabel.Parent = v1
                v1.Parent = AirspeedTape

                return v1
            end

            local function updateSpeedMarks(a1) -- Line: 168; upvalues: u454 (val), u453 (val), acquireSpeedMark (val)
                local v1, v2
                local v3 = math.max(0, (math.floor((a1 - 48) / 10)) * 10)
                local v4 = math.min(500, (math.ceil((a1 + 48) / 10)) * 10)

                for k, v in pairs(u454) do
                    if k < v3 or v4 < k then
                        v.Visible = false
                        u454[k] = nil

                        table.insert(u453, v)
                    end
                end

                for i = v3, v4, 10 do
                    v1 = u454[i]

                    if not v1 then
                        v1 = acquireSpeedMark()
                        v1.Size = UDim2.new(if not (i % 20 == 0) then 0.15 else 0.25, 0, 0, 2)
                        v1.Label.Visible = v2

                        if v2 then
                            v1.Label.Text = tostring(i)
                        end

                        u454[i] = v1
                    end

                    v1.Position = UDim2.new(0.95, 0, 0.5 + -(i - a1) / 80, 0)
                end
            end

            local u457 = {}
            local u458 = {}

            local function acquireAltMark() -- Line: 195; upvalues: u457 (val), AltitudeTape (val)
                local v1 = table.remove(u457)

                if v1 then
                    v1.Visible = true
                    return v1
                end

                v1 = Instance.new("Frame")
                v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                v1.BorderSizePixel = 0
                v1.AnchorPoint = Vector2.new(0, 0.5)
                v1.ZIndex = 2
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Label"
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(0.7, 0, 0, 22)
                TextLabel.Position = UDim2.new(1.3, 0, 0, -12)
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextSize = 17
                TextLabel.Font = Enum.Font.GothamBold
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.ZIndex = 2
                TextLabel.Parent = v1
                v1.Parent = AltitudeTape

                return v1
            end

            local function updateAltMarks(a1) -- Line: 217; upvalues: u458 (val), u457 (val), acquireAltMark (val)
                local v1
                local v2 = math.max(-1000, (math.floor((a1 - 480) / 100)) * 100)
                local v3 = math.min(50000, (math.ceil((a1 + 480) / 100)) * 100)

                for k, v in pairs(u458) do
                    if k < v2 or v3 < k then
                        v.Visible = false
                        u458[k] = nil

                        table.insert(u457, v)
                    end
                end

                for i = v2, v3, 100 do
                    v1 = u458[i]

                    if not v1 then
                        v1 = acquireAltMark()
                        v1.Size = UDim2.new(if not (i % 500 == 0) then 0.18 else 0.25, 0, 0, 2)
                        v1.Label.Text = tostring(i)
                        u458[i] = v1
                    end

                    v1.Position = UDim2.new(0.05, 0, 0.5 + -(i - a1) / 800, 0)
                end
            end

            local u461 = {}
            local u462 = {}
            local u463 = {
                [0] = "N",
                [90] = "E",
                [180] = "S",
                [270] = "W",
                [360] = "N",
            }

            local function acquireCompassMark() -- Line: 244; upvalues: u461 (val), CompassTape (val)
                local v1 = table.remove(u461)

                if v1 then
                    v1.Visible = true
                    return v1
                end

                v1 = Instance.new("Frame")
                v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                v1.BorderSizePixel = 0
                v1.AnchorPoint = Vector2.new(0.5, 0)
                v1.ZIndex = 2
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Label"
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(0, 40, 0, 18)
                TextLabel.Position = UDim2.new(0.5, 0, 1, 2)
                TextLabel.AnchorPoint = Vector2.new(0.5, 0)
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextSize = 15
                TextLabel.Font = Enum.Font.GothamBold
                TextLabel.ZIndex = 2
                TextLabel.Parent = v1
                v1.Parent = CompassTape

                return v1
            end

            local function updateCompassMarks(a1)
                -- Line: 266
                -- upvalues: u462 (val), u461 (val), acquireCompassMark (val), u463 (val)
                local Label, v1, v2, v3, v4
                local v5 = a1

                for k, v in pairs(u462) do
                    v3 = k - v5

                    if v3 > 180 then
                        v3 = v3 - 360
                    end

                    if v3 < -180 then
                        v3 = v3 + 360
                    end

                    if 36 < (math.abs(v3)) then
                        v.Visible = false
                        u462[k] = nil

                        table.insert(u461, v)
                    end
                end

                for i = 0, 360, 5 do
                    v1 = i - v5

                    if v1 > 180 then
                        v1 = v1 - 360
                    end

                    if v1 < -180 then
                        v1 = v1 + 360
                    end

                    v2 = math.abs(v1)

                    if v2 <= 36 then
                        v2 = u462[i]

                        if not v2 then
                            v2 = acquireCompassMark()
                            v2.Size = UDim2.new(0, 2, 0, if not (i % 10 == 0) then 8 else 14)
                            v2.Label.Visible = v3

                            if v3 then
                                Label = v2.Label
                                v4 = not (i % 90 ~= 0) and u463[i] or string.format("%d", i)
                                Label.Text = v4
                            end

                            u462[i] = v2
                        end

                        v2.Position = UDim2.new(0.5 + v1 / 60, 0, 0, 0)
                    end
                end
            end

            local u474 = {}
            local u475 = {}

            local function acquirePitchUnit() -- Line: 301; upvalues: u474 (val), PitchLadder (val)
                local v1 = table.remove(u474)

                if v1 then
                    v1.left.Visible = true
                    v1.right.Visible = true

                    return v1
                end

                local function makeSide(a1, a2, a3, a4, a5, a6) -- Line: 304; upvalues: PitchLadder (upval)
                    local Frame = Instance.new("Frame")
                    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    Frame.BorderSizePixel = 0
                    Frame.AnchorPoint = Vector2.new(a1, 0.5)
                    Frame.ZIndex = 3
                    Frame.Parent = PitchLadder
                    local Frame_2 = Instance.new("Frame")
                    Frame_2.Name = "Tick"
                    Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    Frame_2.BorderSizePixel = 0
                    Frame_2.Size = UDim2.new(0, 3, 0, 12)
                    Frame_2.Position = UDim2.new(a2, 0, 0.5, 0)
                    Frame_2.ZIndex = 3
                    Frame_2.Parent = Frame
                    local TextLabel = Instance.new("TextLabel")
                    TextLabel.Name = "Label"
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.Size = UDim2.new(0, 35, 0, 22)
                    TextLabel.Position = UDim2.new(a3, a4, 0.5, 0)
                    TextLabel.AnchorPoint = Vector2.new(a5, 0.5)
                    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    TextLabel.TextSize = 18
                    TextLabel.Font = Enum.Font.GothamBold
                    TextLabel.TextXAlignment = a6
                    TextLabel.ZIndex = 3
                    TextLabel.Parent = Frame

                    return Frame, Frame_2, TextLabel
                end

                local v2, v3, v4 = makeSide(1, 0, 0, -8, 1, Enum.TextXAlignment.Right)
                local v5, v6, v7 = makeSide(0, 1, 1, 8, 0, Enum.TextXAlignment.Left)

                return {
                    left = v2,
                    right = v5,
                    leftTick = v3,
                    rightTick = v6,
                    leftLabel = v4,
                    rightLabel = v7,
                }
            end

            local function updatePitchLines(a1) -- Line: 342; upvalues: u475 (val), u474 (val), acquirePitchUnit (val)
                local v1, v2, v3
                local v4 = a1 - 24
                local v5 = a1 + 24

                for k, v in pairs(u475) do
                    if k < v4 or v5 < k then
                        v.left.Visible = false
                        v.right.Visible = false
                        u475[k] = nil

                        table.insert(u474, v)
                    end
                end

                for i = -90, 90, 5 do
                    if i ~= 0 and v4 <= i and i <= v5 then
                        v1 = u475[i]

                        if not v1 then
                            v1 = acquirePitchUnit()
                            v3 = if not (math.abs(i) % 10 < 0.1) then 0.06 else 0.12
                            v1.left.Size = UDim2.new(v3, 0, 0, 3)
                            v1.right.Size = UDim2.new(v3, 0, 0, 3)
                            v3 = if i <= 0 then 0 else 1
                            v1.leftTick.AnchorPoint = Vector2.new(0.5, v3)
                            v1.rightTick.AnchorPoint = Vector2.new(0.5, v3)
                            v1.leftLabel.Visible = v2
                            v1.rightLabel.Visible = v2

                            if v2 then
                                v3 = tostring((math.abs((math.floor(i + 0.5)))))
                                v1.leftLabel.Text = v3
                                v1.rightLabel.Text = v3
                            end

                            u475[i] = v1
                        end

                        v2 = 0.5 - (i - a1) * 0.018
                        v1.left.Position = UDim2.new(0.46, 0, v2, 0)
                        v1.right.Position = UDim2.new(0.54, 0, v2, 0)
                    end
                end
            end

            return function()
                -- Line: 383
                -- upvalues: a1 (val), Container (val), u410 (ref), AirspeedValue (val), u407 (ref), u411 (ref), Y (ref)
                -- upvalues: u129 (val), updateSpeedMarks (val), AltitudeValue (val), u408 (ref), u412 (ref), Y_2 (ref)
                -- upvalues: u187 (val), u413 (ref), ClimbValue (val), updateAltMarks (val), u258 (val)
                -- upvalues: updateCompassMarks (val), u31 (val), Sky (val), Ground (val), HorizonLine (val)
                -- upvalues: PitchLadder (val), updatePitchLines (val)
                if a1.Parent and Container.Parent then
                    local v1
                    local CFrame = a1.CFrame
                    local Position = a1.Position
                    local AssemblyLinearVelocity = a1.AssemblyLinearVelocity
                    local v2 = tick()
                    local v3 = math.max(v2 - u410, 0.001)
                    local v4 = math.abs((AssemblyLinearVelocity:Dot(CFrame.LookVector))) * 0.28
                        * 1.94384
                    AirspeedValue.Text = string.format("%d", (math.floor(v4 + 0.5)))
                    local v5 = (v4 - u407) / v3 * 6
                    u411 = u411 + (v5 - u411) * 0.1
                    local v6 = Y / 80
                    v5 = math.clamp(u411 * v6, -Y * 0.4, Y * 0.4)

                    if not (1 < (math.abs(u411))) then
                        u129.Visible = false
                    else
                        u129.Visible = true
                        u129.Size = UDim2.new(0, 4, 0, (math.abs(v5)))
                        v1 = v5 > 0 and Vector2.new(0, 1) or Vector2.new(0, 0)
                        u129.AnchorPoint = v1
                        u129.Position = UDim2.new(0.92, 0, 0.5, 0)
                    end

                    updateSpeedMarks(v4)

                    v6 = Position.Y * 0.28 * 3.28084
                    AltitudeValue.Text = string.format("%d", (math.floor(v6 + 0.5)))
                    v5 = (v6 - u408) / v3
                    v3 = v5 * 6
                    u412 = u412 + (v3 - u412) * 0.1
                    v3 = Y_2 / 800
                    local v7 = math.clamp(u412 * v3, -Y_2 * 0.4, Y_2 * 0.4)

                    if not (10 < (math.abs(u412))) then
                        u187.Visible = false
                    else
                        u187.Visible = true
                        u187.Size = UDim2.new(0, 4, 0, (math.abs(v7)))
                        v1 = v7 > 0 and Vector2.new(0, 1) or Vector2.new(0, 0)
                        u187.AnchorPoint = v1
                        u187.Position = UDim2.new(0.08, 0, 0.5, 0)
                    end

                    v3 = v5 * 60
                    u413 = u413 + (v3 - u413) * 0.15
                    v3 = math.floor((u413 + 5) / 10) * 10

                    if (math.abs(v3)) < 50 then
                        ClimbValue.Text = "0"
                    elseif not (v3 > 0) then
                        ClimbValue.Text = tostring(v3)
                    else
                        ClimbValue.Text = "+" .. tostring(v3)
                    end

                    updateAltMarks(v6)

                    v3 = math.deg((math.atan2(-CFrame.LookVector.X, -CFrame.LookVector.Z)))

                    if v3 < 0 then
                        v3 = v3 + 360
                    end

                    u258.Text = (string.format("%03d", (math.floor(v3 + 0.5)))) .. "°"
                    updateCompassMarks(v3)

                    v3 = math.deg((math.asin((math.clamp(CFrame.LookVector.Y, -1, 1)))))
                    u31.Rotation = (math.deg((math.atan2(CFrame.RightVector.Y, CFrame.UpVector.Y))))
                    v5 = v3 * 0.018
                    Sky.Position = UDim2.new(0.5, 0, v5 + 0.5, 0)
                    Ground.Position = UDim2.new(0.5, 0, v5 + 0.5, 0)
                    HorizonLine.Position = UDim2.new(0.5, 0, v5 + 0.5, 0)
                    PitchLadder.Position = UDim2.new(0.5, 0, v5 + 0.5, 0)

                    updatePitchLines(v3)

                    u407 = v4
                    u408 = v6
                    u410 = v2
                end
            end
        end
    end,
}
u16.Lights = {
    ownerOnly = false,
    interval = 0,
    cullRange = 1000,
    make = function(a1) -- Line: 465
        local u202 = nil
        local v1 = a1

        while true do
            v1 = v1:FindFirstAncestorWhichIsA("Model")

            if not v1 then
                break
            end

            if not v1:FindFirstChild("HullNode") and not v1.Name:match("^Chassis") then
                continue
            end

            u202 = v1
            break
        end

        local HullNode = u202 and u202:FindFirstChild("HullNode")

        if u202 and HullNode then
            local Adornee, Attribute, Hold, v2, v3, v4
            task.wait()

            local function getConeAlpha(a1, a2, a3) -- Line: 486
                if not a1 then
                    return 1
                end

                return (math.clamp(1 - math.deg((math.acos((math.clamp((a3 - a1.WorldPosition).Unit:Dot(a1.WorldCFrame.YVector), -1, 1))))) / a2, 0, 1))
            end

            local function applyBillboards(a1, a2) -- Line: 495
                local attachment, coneAngle, v1, v2
                local v3 = a1.part.Material == Enum.Material.Neon
                local Color = a1.part.Color
                local v4, v5 = a1, a2

                for i, v in ipairs(a1.billboards) do
                    if not v3 then
                        v2 = 0
                    else
                        attachment = v.attachment
                        coneAngle = v4.coneAngle
                        v2 = (if attachment then
                            math.clamp(1 - math.deg((math.acos((math.clamp((v5 - attachment.WorldPosition).Unit:Dot(attachment.WorldCFrame.YVector), -1, 1))))) / coneAngle, 0, 1)
                        else
                            1)
                            or 0
                    end

                    v1 = v2 > 0

                    if v.visible ~= v1 then
                        v.visible = v1
                        v.billboard.Enabled = v1
                        v.hold.Visible = v1
                    end

                    if v.color ~= Color then
                        v.color = Color
                        v.hold.ImageColor3 = Color
                    end

                    if v1 and v.transparency ~= 1 - v2 then
                        v.transparency = 1 - v2
                        v.hold.ImageTransparency = v.transparency
                    end
                end
            end

            local function applyLightState(a1, a2) -- Line: 516
                if a1.state == a2 then
                    return
                end

                a1.state = a2
                local v1, v2 = a1, a2

                for i, v in ipairs(a1.lights) do
                    v.light.Enabled = v2
                    v.light.Brightness = v2 and v.originalBrightness or 0
                end

                v1.part.Material = v2 and Enum.Material.Neon or Enum.Material.Glass
                local v3 = if not v2 then 0.5 else 0
                v1.part.Transparency = v3
            end

            local u214 = {position = {}, strobe = {}, beacon = {}, landing = {}}

            for i, v in ipairs(a1:GetChildren()) do
                if v:IsA("BasePart") then
                    Attribute = v:GetAttribute("LightType")

                    if Attribute then
                        v2 = {}

                        for i2, i3 in ipairs(v:GetDescendants()) do
                            if i3:IsA("Light") then
                                i3.Color = v.Color
                                table.insert(
                                    v2,
                                    {light = i3, originalBrightness = i3.Brightness}
                                )
                            end
                        end

                        v3 = {}

                        for i4, j in ipairs(v:GetDescendants()) do
                            if j:IsA("BillboardGui") and j.Name == "Light" then
                                Hold = j:FindFirstChild("Hold")

                                if Hold then
                                    Hold.ImageColor3 = v.Color
                                    Adornee = if not j.Adornee then
                                        v:FindFirstChildWhichIsA("Attachment")
                                    else
                                        if not j.Adornee:IsA("Attachment") then
                                            v:FindFirstChildWhichIsA("Attachment")
                                        else
                                            j.Adornee

                                    table.insert(
                                        v3,
                                        {billboard = j, hold = Hold, attachment = Adornee}
                                    )
                                end
                            end
                        end

                        if #v2 > 0 then
                            v4 = {
                                timer = 0,
                                part = v,
                                lights = v2,
                                billboards = v3,
                                coneAngle = v:GetAttribute("Angle") or 45,
                            }

                            if Attribute == "position" then
                                table.insert(u214.position, v4)
                            elseif Attribute == "strobe" then
                                v4.interval = v:GetAttribute("StrobeInterval") or 1.2
                                v4.duration = v:GetAttribute("StrobeDuration") or 0.1

                                table.insert(u214.strobe, v4)
                            elseif Attribute == "beacon" then
                                table.insert(u214.beacon, v4)
                            elseif Attribute == "landing" then
                                table.insert(u214.landing, v4)
                            end
                        end
                    end
                end
            end

            if #u214.position == 0
                and #u214.strobe == 0
                and #u214.beacon == 0
                and #u214.landing == 0 then
                return
            end

            local u66 = 0
            local u68 = tick()

            return function(a1)
                -- Line: 584
                -- upvalues: u68 (ref), u202 (ref), u214 (val), applyLightState (val), applyBillboards (val), u66 (ref)
                local part_2, v1, v2
                local v3 = tick()
                local v4 = math.min(v3 - u68, 0.1)
                u68 = v3
                v3 = u202:GetAttribute("LightNav") or false
                local v5 = u202:GetAttribute("LightStrobes") or false
                local v6 = u202:GetAttribute("LightLanding") or false

                for i, v in ipairs(u214.position) do
                    applyLightState(v, v3)
                    applyBillboards(v, a1)
                end

                for i2, i3 in ipairs(u214.landing) do
                    applyLightState(i3, v6)
                    applyBillboards(i3, a1)
                end

                if not v5 then
                    for i4, j in ipairs(u214.strobe) do
                        j.timer = 0

                        if j.state ~= false then
                            j.state = false

                            for i5, k in ipairs(j.lights) do
                                k.light.Enabled = false
                                k.light.Brightness = 0
                            end

                            j.part.Material = Enum.Material.Glass
                            j.part.Transparency = 0.5
                        end

                        applyBillboards(j, a1)
                    end
                elseif not v3 then
                    for i6, n in ipairs(u214.strobe) do
                        n.timer = 0

                        if n.state ~= false then
                            n.state = false

                            for i7, m in ipairs(n.lights) do
                                m.light.Enabled = false
                                m.light.Brightness = 0
                            end

                            n.part.Material = Enum.Material.Glass
                            n.part.Transparency = 0.5
                        end

                        applyBillboards(n, a1)
                    end
                else
                    local timer, v7

                    for i8, i52 in ipairs(u214.strobe) do
                        i52.timer = i52.timer + v4
                        timer = i52.timer

                        if i52.interval <= timer then
                            i52.timer = i52.timer - i52.interval
                        end

                        v7 = i52.timer < i52.duration
                        applyLightState(i52, v7)
                        applyBillboards(i52, a1)
                    end
                end

                u66 = u66 + v4
                v5 = (math.sin(u66 * 2 * 3.141592653589793 * 2) + 1) / 2

                for i9, i62 in ipairs(u214.beacon) do
                    if v3 then
                        i62.state = nil

                        for i11, i82 in ipairs(i62.lights) do
                            i82.light.Enabled = true
                            i82.light.Brightness = i82.originalBrightness * v5
                        end

                        i62.part.Material = v5 > 0.5 and Enum.Material.Neon
                            or Enum.Material.Glass
                        part_2 = i62.part
                        v2 = v5 > 0.5 and 1 - v5 or 0.5 - v5 + 0.5
                        part_2.Transparency = v2
                    elseif i62.state ~= false then
                        i62.state = false

                        for i10, i72 in ipairs(i62.lights) do
                            i72.light.Enabled = false
                            i72.light.Brightness = 0
                        end

                        i62.part.Material = Enum.Material.Glass
                        i62.part.Transparency = 0.5
                    end

                    applyBillboards(i62, v1)
                end
            end, HullNode
        end
    end,
}
local u27 = {}
local u28 = {}

local function register(a1) -- Line: 644; upvalues: u27 (val), u28 (val), u16 (val)
    if not u27[a1] and not u28[a1] then
        local u7 = u16[a1.Name]

        if not u7 then
            return
        end

        u28[a1] = true
        task.spawn(function() -- Line: 649; upvalues: u7 (val), a1 (val), u28 (upval), u27 (upval)
            local v1, v2 = u7.make(a1)
            u28[a1] = nil

            if v1 and a1.Parent and not u27[a1] then
                local v3 = u7.cullRange or 200
                u27[a1] = {
                    acc = 0,
                    part = a1,
                    update = v1,
                    driver = u7,
                    posPart = v2 or a1,
                    rangeSq = v3 * v3,
                }
            end
        end)
    end
end

for i, v in ipairs(_workspace:GetDescendants()) do
    if u16[v.Name] and not u27[v] and not u28[v] then
        local u65 = u16[v.Name]

        if u65 then
            u28[v] = true
            task.spawn(function() -- Line: 649; upvalues: u65 (val), v (val), u28 (val), u27 (val)
                local v1, v2 = u65.make(v)
                u28[v] = nil

                if v1 and v.Parent and not u27[v] then
                    local v3 = u65.cullRange or 200
                    u27[v] = {
                        acc = 0,
                        part = v,
                        update = v1,
                        driver = u65,
                        posPart = v2 or v,
                        rangeSq = v3 * v3,
                    }
                end
            end)
        end
    end
end

_workspace.DescendantAdded:Connect(function(a1) -- Line: 667; upvalues: u16 (val), u27 (val), u28 (val)
    if u16[a1.Name] and not u27[a1] then
        if u28[a1] then
            return
        end

        local u10 = u16[a1.Name]

        if not u10 then
            return
        end

        u28[a1] = true
        task.spawn(function() -- Line: 649; upvalues: u10 (val), a1 (val), u28 (upval), u27 (upval)
            local v1, v2 = u10.make(a1)
            u28[a1] = nil

            if v1 and a1.Parent and not u27[a1] then
                local v3 = u10.cullRange or 200
                u27[a1] = {
                    acc = 0,
                    part = a1,
                    update = v1,
                    driver = u10,
                    posPart = v2 or a1,
                    rangeSq = v3 * v3,
                }
            end
        end)
    end
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 671; upvalues: _workspace (val), u14 (val), u27 (val)
    local acc, posPart, v1, v2
    local CurrentCamera = _workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local Position = CurrentCamera.CFrame.Position
    local v3 = _workspace:FindFirstChild("Vehicles")
    local v4 = v3 and v3:FindFirstChild(u14)

    for k, v in pairs(u27) do
        if k.Parent then
            v2 = nil

            if not v4 then
                if not v.driver.ownerOnly then
                    posPart = v.posPart

                    if posPart.Parent then
                        v1 = posPart.Position - Position
                        v2 = (v1:Dot(v1)) <= v.rangeSq
                    end
                end
            elseif k:IsDescendantOf(v4) then
                v2 = true
            elseif not v.driver.ownerOnly then
                posPart = v.posPart

                if posPart.Parent then
                    v1 = posPart.Position - Position
                    v2 = (v1:Dot(v1)) <= v.rangeSq
                end
            end

            if v2 then
                v.acc = v.acc + a1
                acc = v.acc

                if v.driver.interval <= acc then
                    v.acc = 0
                    v.update(Position)
                end
            end
        else
            u27[k] = nil
        end
    end
end)