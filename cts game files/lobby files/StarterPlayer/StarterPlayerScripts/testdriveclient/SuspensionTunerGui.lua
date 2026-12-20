-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.SuspensionTunerGui
-- Decompile time: 114.18 ms

local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local Players = game:GetService("Players")
local SuspensionTuning = require(game.ReplicatedStorage:WaitForChild("SuspensionTuning"))
local BotCountermeasures = script.Parent:FindFirstChild("BotCountermeasures")
local u44 = BotCountermeasures and require(BotCountermeasures)

local function fmtMul(a1) -- Line: 12; types: a1: number
    return string.format("%.2fx", a1)
end

local function fmtOffset(a1) -- Line: 15; types: a1: number
    if (math.abs(a1)) < 0.005 then
        return "0.00"
    end

    return string.format("%+.2f", a1)
end

local function fmtClock(a1) -- Line: 21; types: a1: number
    local v1 = math.floor(a1 + 1e-06)
    local v2 = math.floor((a1 - v1) * 60 + 0.5)

    if v2 >= 60 then
        v1 = v1 + 1
        v2 = v2 - 60
    end

    v1 = v1 % 24

    return string.format("%02d:%02d", v1, v2)
end

local u48 = {
    MinScale = 0.6,
    MaxScale = 2.5,
    PanelTransparency = 0.35,
    TodPanelHeight = 48,
    CmPanelHeight = 56,
    CmButtonPadding = 4,
    ToggleGap = 8,
    CollapsedMargin = 12,
    ToggleSizeScale = 1.25,
}
u48.PanelSize = UDim2.new(0, 250, 0, 220)
u48.PanelPosition = UDim2.new(1, -16, 1, -16)
u48.ReferenceSize = Vector2.new(1920, 1080)
u48.PanelColor = Color3.fromRGB(15, 15, 15)
u48.CornerRadius = UDim.new(0, 8)
u48.Font = Enum.Font.Gotham
u48.BoldFont = Enum.Font.GothamBold
u48.TextColor = Color3.fromRGB(200, 200, 200)
local Value = game.ReplicatedStorage:FindFirstChild("THEME")
    and game.ReplicatedStorage.THEME.Value
    or Color3.fromRGB(255, 149, 0)
u48.AccentColor = Value
u48.TrackColor = Color3.fromRGB(60, 60, 60)
u48.KnobColor = Color3.fromRGB(230, 230, 230)
u48.StepColor = Color3.fromRGB(45, 45, 45)
u48.StatusColor = Color3.fromRGB(120, 220, 120)
u48.HintColor = Color3.fromRGB(130, 130, 130)
u48.FocusButton = Enum.KeyCode.ButtonSelect
u48.Sliders = {
    {
        key = "stiffness",
        label = "Spring Stiffness",
        min = 0.5,
        max = 2,
        step = 0.05,
        default = 1,
        fmt = fmtMul,
    },
    {
        key = "damping",
        label = "Spring Damping",
        min = 0.5,
        max = 2,
        step = 0.05,
        default = 1,
        fmt = fmtMul,
    },
    {
        key = "rideheight",
        label = "Ride Height",
        min = -0.4,
        max = 0.4,
        step = 0.05,
        default = 0,
        fmt = fmtOffset,
    },
}
u48.TimeSlider = {
    key = "timeofday",
    label = "TIME",
    min = 0,
    max = 24,
    step = 0.5,
    default = 12,
    minusSymbol = "🌙",
    plusSymbol = "☀️",
    labelBold = true,
    fmt = fmtClock,
}
u48.CmOffTextColor = Color3.fromRGB(130, 130, 130)
local u141 = {}
local u142 = nil

local function applyTodLighting(a1) -- Line: 82
    local Lighting = game.Lighting
    local Attribute = Lighting:GetAttribute("QOLOP_AmbientBase")
    local Attribute_2 = Lighting:GetAttribute("QOLOP_OutdoorAmbientBase")
    local Attribute_3 = Lighting:GetAttribute("QOLOP_ExposureBase")

    if Attribute and Attribute_2 and Attribute_3 then
        local v1 = -math.cos((math.rad(a1 % 24 * 60 / 4)))
        local v2 = math.clamp((math.sign(v1)) * math.abs(v1) ^ 0.5, 0, 1)
        Lighting.Ambient = Color3.new(Attribute.R * v2, Attribute.G * v2, Attribute.B * v2)
        Lighting.OutdoorAmbient = Color3.new(Attribute_2.R * v2, Attribute_2.G * v2, Attribute_2.B * v2)
        Lighting.ExposureCompensation = Attribute_3 + (1 - v2)
    end
end

local u144 = nil
local v1 = game.ReplicatedStorage:FindFirstChild("onteststop")

if v1 then
    v1.Event:Connect(function() -- Line: 104; upvalues: u144 (ref)
        u144 = nil
    end)
end

local u157 = false

local function clampToDef(a1, a2) -- Line: 112; types: a2: number
    return (math.clamp(a1.default + (math.round(((math.clamp(a2, a1.min, a1.max)) - a1.default) / a1.step)) * a1.step, a1.min, a1.max))
end

local function makeText(a1, a2, a3, a4, a5, a6) -- Line: 119; upvalues: u48 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = a3
    TextLabel.Position = a4
    TextLabel.Font = a5 or u48.Font
    TextLabel.Text = a2
    TextLabel.TextColor3 = a6 or u48.TextColor
    TextLabel.TextSize = 13
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = a1

    return TextLabel
end

local function makeStepper(a1, a2, a3) -- Line: 133; upvalues: u48 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Size = UDim2.new(0, 18, 0, 18)
    TextButton.AnchorPoint = Vector2.new(if not a3 then 0 else 1, 0)
    local v1 = a3 and UDim2.new(1, 0, 0, 22) or UDim2.new(0, 0, 0, 22)
    TextButton.Position = v1
    TextButton.BackgroundColor3 = u48.StepColor
    TextButton.BackgroundTransparency = 0.1
    TextButton.AutoButtonColor = true
    TextButton.Font = u48.BoldFont
    TextButton.Text = a2
    TextButton.TextSize = 16
    TextButton.TextColor3 = u48.TextColor
    TextButton.Selectable = true

    TextButton:AddTag("clicksound")

    TextButton.Parent = a1
    v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 4)

    return TextButton
end

local function makeSlider(a1, a2, a3, a4, a5, a6)
    -- Line: 152
    -- upvalues: u48 (val), makeStepper (val), UserInputService (val)
    local min = a4.min
    local max = a4.max
    local Frame_4 = Instance.new("Frame")
    Frame_4.BackgroundTransparency = 1
    Frame_4.Size = UDim2.new(1, -24, 0, 40)
    Frame_4.Position = UDim2.new(0, 12, 0, a3)
    Frame_4.Parent = a1
    local label = a4.label
    local v1 = UDim2.new(0.7, 0, 0, 16)
    local v2 = UDim2.new(0, 0, 0, 0)
    local BoldFont = a4.labelBold and u48.BoldFont or nil
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = v1
    TextLabel.Position = v2
    TextLabel.Font = BoldFont or u48.Font
    TextLabel.Text = label
    TextLabel.TextColor3 = u48.TextColor
    TextLabel.TextSize = 13
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Frame_4
    v1 = a4.fmt(a5)
    v2 = UDim2.new(0.3, 0, 0, 16)
    local v3 = UDim2.new(0.7, 0, 0, 0)
    local BoldFont_2 = u48.BoldFont
    local AccentColor = u48.AccentColor
    local u93 = Instance.new("TextLabel")
    u93.BackgroundTransparency = 1
    u93.Size = v2
    u93.Position = v3
    u93.Font = BoldFont_2 or u48.Font
    u93.Text = v1
    u93.TextColor3 = AccentColor or u48.TextColor
    u93.TextSize = 13
    u93.TextXAlignment = Enum.TextXAlignment.Left
    u93.Parent = Frame_4
    u93.TextXAlignment = Enum.TextXAlignment.Right
    v1 = makeStepper(Frame_4, a4.minusSymbol or "−", false)
    v2 = makeStepper(Frame_4, a4.plusSymbol or "+", true)
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = u48.TrackColor
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(1, -48, 0, 5)
    Frame.Position = UDim2.new(0, 24, 0, 28)
    Frame.Parent = Frame_4
    local v4 = Instance.new("UICorner", Frame)
    v4.CornerRadius = UDim.new(1, 0)
    local Frame_2 = Instance.new("Frame")
    Frame_2.BackgroundColor3 = u48.AccentColor
    Frame_2.BorderSizePixel = 0
    Frame_2.Size = UDim2.new(0, 0, 1, 0)
    Frame_2.Parent = Frame
    local v5 = Instance.new("UICorner", Frame_2)
    v5.CornerRadius = UDim.new(1, 0)
    local Frame_3 = Instance.new("Frame")
    Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_3.BackgroundColor3 = u48.KnobColor
    Frame_3.BorderSizePixel = 0
    Frame_3.Size = UDim2.new(0, 13, 0, 13)
    Frame_3.Position = UDim2.new(0, 0, 0.5, 0)
    Frame_3.ZIndex = 2
    Frame_3.Parent = Frame
    local v6 = Instance.new("UICorner", Frame_3)
    v6.CornerRadius = UDim.new(1, 0)
    local TextButton = Instance.new("TextButton")
    TextButton.Text = ""
    TextButton.BackgroundTransparency = 1
    TextButton.Size = UDim2.new(1, -48, 0, 24)
    TextButton.Position = UDim2.new(0, 24, 0, 18)
    TextButton.ZIndex = 3
    TextButton.Selectable = false
    TextButton.Parent = Frame_4
    local u224 = a5

    local function render()
        -- Line: 204
        -- upvalues: u224 (ref), min (val), max (val), Frame_2 (val), Frame_3 (val), u93 (val), a4 (val)
        local v1 = (u224 - min) / (max - min)
        Frame_2.Size = UDim2.new(v1, 0, 1, 0)
        Frame_3.Position = UDim2.new(v1, 0, 0.5, 0)
        u93.Text = a4.fmt(u224)
    end

    render()

    local function commit(a1, a2)
        -- Line: 212
        -- upvalues: a4 (val), u224 (ref), render (val), a6 (val)
        -- types: a1: number, a2: boolean
        local v1 = math.clamp(a4.default + (math.round(((math.clamp(a1, a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max)

        if v1 ~= u224 or a2 then
            render()
            a6(v1, a2)
        end
    end

    local function setFromX(a1, a2)
        -- Line: 221
        -- upvalues: Frame (val), min (val), max (val), a4 (val), u224 (ref), render (val), a6 (val)
        -- types: a1: number, a2: boolean
        local v1 = math.clamp(a4.default + (math.round(((math.clamp(min + (math.clamp((a1 - Frame.AbsolutePosition.X) / math.max(Frame.AbsoluteSize.X, 1), 0, 1)) * (max - min), a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max)

        if v1 ~= u224 or a2 then
            render()
            a6(v1, a2)
        end
    end

    local u245 = false

    TextButton.InputBegan:Connect(function(a1)
        -- Line: 227
        -- upvalues: u245 (ref), Frame (val), min (val), max (val), a4 (val), u224 (ref), render (val), a6 (val)
        if a1.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        u245 = true
        local v1 = math.clamp(a4.default + (math.round(((math.clamp(min + (math.clamp((a1.Position.X - Frame.AbsolutePosition.X) / math.max(Frame.AbsoluteSize.X, 1), 0, 1)) * (max - min), a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max)

        if v1 == u224 then
            return
        end

        render()
        a6(v1, false)
    end)

    table.insert(
        a2,
        (UserInputService.InputChanged:Connect(function(a1)
            -- Line: 234
            -- upvalues: u245 (ref), Frame (val), min (val), max (val), a4 (val), u224 (ref), render (val), a6 (val)
            if u245 then
                if a1.UserInputType ~= Enum.UserInputType.MouseMovement
                    and a1.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local v1 = math.clamp(a4.default + (math.round(((math.clamp(min + (math.clamp((a1.Position.X - Frame.AbsolutePosition.X) / math.max(Frame.AbsoluteSize.X, 1), 0, 1)) * (max - min), a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max)

                if v1 == u224 then
                    return
                end

                render()
                a6(v1, false)
            end
        end))
    )

    table.insert(
        a2,
        (UserInputService.InputEnded:Connect(function(a1)
            -- Line: 240
            -- upvalues: u245 (ref), Frame (val), min (val), max (val), a4 (val), u224 (ref), render (val), a6 (val)
            if u245 then
                if a1.UserInputType == Enum.UserInputType.MouseButton1
                    or a1.UserInputType == Enum.UserInputType.Touch then
                    u245 = false
                    u224 = (math.clamp(a4.default + (math.round(((math.clamp(min + (math.clamp((a1.Position.X - Frame.AbsolutePosition.X) / math.max(Frame.AbsoluteSize.X, 1), 0, 1)) * (max - min), a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max))

                    render()
                    a6(u224, true)
                end
            end
        end))
    )

    v1.Activated:Connect(function() -- Line: 248; upvalues: u224 (ref), a4 (val), render (val), a6 (val)
        u224 = (math.clamp(a4.default + (math.round(((math.clamp(u224 - a4.step, a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max))
        render()
        a6(u224, true)
    end)

    v2.Activated:Connect(function() -- Line: 251; upvalues: u224 (ref), a4 (val), render (val), a6 (val)
        u224 = (math.clamp(a4.default + (math.round(((math.clamp(u224 + a4.step, a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max))
        render()
        a6(u224, true)
    end)

    return {
        minus = v1,
        plus = v2,
        set = function(a1, a2)
            -- Line: 259
            -- upvalues: u224 (ref), a4 (val), render (val), a6 (val)
            -- types: a1: number, a2: boolean
            u224 = math.clamp(a4.default + (math.round(((math.clamp(a1, a4.min, a4.max)) - a4.default) / a4.step)) * a4.step, a4.min, a4.max)
            render()

            if a2 then
                a6(u224, true)
            end
        end,
    }
end

local function linkSelection(a1) -- Line: 269
    local v1

    for i, v in ipairs(a1) do
        v.minus.NextSelectionRight = v.plus
        v.plus.NextSelectionLeft = v.minus
        v1 = a1[i + 1]

        if v1 then
            v.minus.NextSelectionDown = v1.minus
            v.plus.NextSelectionDown = v1.plus
            v1.minus.NextSelectionUp = v.minus
            v1.plus.NextSelectionUp = v.plus
        end
    end
end

local function cursorOn() -- Line: 283; upvalues: GamepadService (val)
    return GamepadService.GamepadCursorEnabled == true
end

local function hintText() -- Line: 287; upvalues: u142 (ref), GamepadService (val)
    if u142 and u142.focused then
        return "View: exit  -  D-Pad + (A) to adjust"
    end

    if GamepadService.GamepadCursorEnabled == true then
        return "View: tune with D-Pad"
    end

    return "View: on-screen cursor"
end

local function refreshHint() -- Line: 297; upvalues: u142 (ref), GamepadService (val)
    if u142 and u142.hintLabel then
        u142.hintLabel.Text = if not u142 or not u142.focused then
            if not (GamepadService.GamepadCursorEnabled == true) then
                "View: on-screen cursor"
            else
                "View: tune with D-Pad"
        else
            "View: exit  -  D-Pad + (A) to adjust"
    end
end

local function setCursor(a1) -- Line: 303; upvalues: GamepadService (val); types: a1: boolean
    pcall(function() -- Line: 304; upvalues: a1 (val), GamepadService (upval)
        if a1 then
            GamepadService:EnableGamepadCursor(nil)
            return
        end

        GamepadService:DisableGamepadCursor()
    end)
end

local function setFocused(a1)
    -- Line: 313
    -- upvalues: u142 (ref), GuiService (val), u157 (ref), GamepadService (val)
    -- types: a1: boolean
    if not u142 then
        return
    end

    u142.focused = a1

    if shared.testDriveNavClaim then
        shared.testDriveNavClaim("susptuner", a1)
    end

    if not a1 then
        if u142.gui
            and GuiService.SelectedObject
            and GuiService.SelectedObject:IsDescendantOf(u142.gui) then
            GuiService.SelectedObject = u142.prevSelected
        end

        u142.prevSelected = nil
    else
        u142.prevSelected = GuiService.SelectedObject

        if not u157 then
            local v1 = u142.rows[1]
            GuiService.SelectedObject = v1 and v1.minus or nil
        else
            GuiService.SelectedObject = u142.toggleBtn
        end
    end

    if u142 and u142.hintLabel then
        u142.hintLabel.Text = if not u142 or not u142.focused then
            if not (GamepadService.GamepadCursorEnabled == true) then
                "View: on-screen cursor"
            else
                "View: tune with D-Pad"
        else
            "View: exit  -  D-Pad + (A) to adjust"
    end
end

local function cycleGamepadMode()
    -- Line: 340
    -- upvalues: u142 (ref), GuiService (val), GamepadService (val), u157 (ref)
    if not u142 then
        return
    end

    if not u142.focused then
        local v1 = GamepadService.GamepadCursorEnabled == true

        if not v1 then
            local u108 = true
            pcall(function() -- Line: 304; upvalues: u108 (val), GamepadService (upval)
                if u108 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            task.defer(function()
                -- Line: 350
                -- upvalues: u142 (upval), GamepadService (upval), GuiService (upval), u157 (upval)
                if u142 and not u142.focused then
                    local v1 = GamepadService.GamepadCursorEnabled == true

                    if not v1 and u142 then
                        u142.focused = true

                        if shared.testDriveNavClaim then
                            shared.testDriveNavClaim("susptuner", true)
                        end

                        u142.prevSelected = GuiService.SelectedObject

                        if not u157 then
                            v1 = u142.rows[1]
                            GuiService.SelectedObject = v1 and v1.minus or nil
                        else
                            GuiService.SelectedObject = u142.toggleBtn
                        end

                        if u142 and u142.hintLabel then
                            u142.hintLabel.Text = if not u142 or not u142.focused then
                                if not (GamepadService.GamepadCursorEnabled == true) then
                                    "View: on-screen cursor"
                                else
                                    "View: tune with D-Pad"
                            else
                                "View: exit  -  D-Pad + (A) to adjust"
                        end
                    end
                end

                if u142 and u142.hintLabel then
                    u142.hintLabel.Text = if not u142 or not u142.focused then
                        if not (GamepadService.GamepadCursorEnabled == true) then
                            "View: on-screen cursor"
                        else
                            "View: tune with D-Pad"
                    else
                        "View: exit  -  D-Pad + (A) to adjust"
                end
            end)
        else
            local u58 = false
            pcall(function() -- Line: 304; upvalues: u58 (val), GamepadService (upval)
                if u58 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            if u142 then
                u142.focused = true

                if shared.testDriveNavClaim then
                    shared.testDriveNavClaim("susptuner", true)
                end

                u142.prevSelected = GuiService.SelectedObject

                if not u157 then
                    v1 = u142.rows[1]
                    GuiService.SelectedObject = v1 and v1.minus or nil
                else
                    GuiService.SelectedObject = u142.toggleBtn
                end

                if u142 and u142.hintLabel then
                    u142.hintLabel.Text = if not u142 or not u142.focused then
                        if not (GamepadService.GamepadCursorEnabled == true) then
                            "View: on-screen cursor"
                        else
                            "View: tune with D-Pad"
                    else
                        "View: exit  -  D-Pad + (A) to adjust"
                end
            end
        end
    else
        if u142 then
            u142.focused = false

            if shared.testDriveNavClaim then
                shared.testDriveNavClaim("susptuner", false)
            end

            if u142.gui
                and GuiService.SelectedObject
                and GuiService.SelectedObject:IsDescendantOf(u142.gui) then
                GuiService.SelectedObject = u142.prevSelected
            end

            u142.prevSelected = nil

            if u142 and u142.hintLabel then
                u142.hintLabel.Text = if not u142 or not u142.focused then
                    if not (GamepadService.GamepadCursorEnabled == true) then
                        "View: on-screen cursor"
                    else
                        "View: tune with D-Pad"
                else
                    "View: exit  -  D-Pad + (A) to adjust"
            end
        end

        local u49 = false
        pcall(function() -- Line: 304; upvalues: u49 (val), GamepadService (upval)
            if u49 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)
    end

    if u142 and u142.hintLabel then
        u142.hintLabel.Text = if not u142 or not u142.focused then
            if not (GamepadService.GamepadCursorEnabled == true) then
                "View: on-screen cursor"
            else
                "View: tune with D-Pad"
        else
            "View: exit  -  D-Pad + (A) to adjust"
    end
end

function u141.hide() -- Line: 360; upvalues: u142 (ref), ContextActionService (val), GuiService (val)
    if u142 then
        local u1 = u142
        u142 = nil

        if u1.focusBound then
            pcall(function() -- Line: 365; upvalues: ContextActionService (upval)
                ContextActionService:UnbindAction("SuspTunerToggle")
            end)
        end

        if u1.focused and shared.testDriveNavClaim then
            shared.testDriveNavClaim("susptuner", false)
        end

        if u1.gui
            and GuiService.SelectedObject
            and GuiService.SelectedObject:IsDescendantOf(u1.gui) then
            GuiService.SelectedObject = u1.prevSelected
        end

        for i, v in ipairs(u1.conns) do
            pcall(function() -- Line: 378; upvalues: v (val)
                v:Disconnect()
            end)
        end

        if u1.gui then
            pcall(function() -- Line: 383; upvalues: u1 (val)
                u1.gui:Destroy()
            end)
        end
    end
end

function u141.setStatus(a1) -- Line: 390; upvalues: u142 (ref); types: a1: string
    if u142 and u142.statusLabel and u142.statusLabel.Parent then
        u142.statusLabel.Text = a1
    end
end

function u141.show(a1)
    -- Line: 396
    -- upvalues: u141 (val), Players (val), SuspensionTuning (val), u142 (ref), u48 (val), makeSlider (val), u144 (ref)
    -- upvalues: applyTodLighting (val), linkSelection (val), u157 (ref), GuiService (val), UserInputService (val)
    -- upvalues: GamepadService (val), u44 (ref), ContextActionService (val), cycleGamepadMode (val), refreshHint (val)
    local Offset, u447, v1, v2, v3, v4
    u141.hide()

    local LocalPlayer = Players.LocalPlayer
    local v5 = a1.suspension ~= false
    local u25 = nil

    if v5 then
        u25 = {
            stiffness = SuspensionTuning.clampMul(a1.stiffness),
            damping = SuspensionTuning.clampMul(a1.damping),
            rideheight = SuspensionTuning.clampRideHeight(a1.rideheight),
        }
    end

    local u26 = {}
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SuspensionTuner"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 50

    ScreenGui.Destroying:Connect(function() -- Line: 418; upvalues: u142 (upval), ScreenGui (val), u141 (upval)
        if u142 and u142.gui == ScreenGui then
            u141.hide()
        end
    end)

    ScreenGui.Parent = LocalPlayer.PlayerGui
    local u44_2 = Instance.new("Frame")
    u44_2.Name = "Root"
    u44_2.AnchorPoint = Vector2.new(1, 1)
    u44_2.Position = u48.PanelPosition
    u44_2.Size = UDim2.new(0, u48.PanelSize.X.Offset, 0, 400)
    u44_2.BackgroundTransparency = 1
    u44_2.Parent = ScreenGui
    local Frame = Instance.new("Frame")
    Frame.Name = "Stack"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    Frame.Parent = u44_2
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.Parent = Frame

    local function makeCard(a1, a2) -- Line: 446; upvalues: u48 (upval), Frame (val)
        local Frame_2 = Instance.new("Frame")
        Frame_2.Size = UDim2.new(1, 0, 0, a1)
        Frame_2.BackgroundColor3 = u48.PanelColor
        Frame_2.BackgroundTransparency = u48.PanelTransparency
        Frame_2.BorderSizePixel = 0
        Frame_2.LayoutOrder = a2
        Frame_2.Parent = Frame
        local v1 = Instance.new("UICorner", Frame_2)
        v1.CornerRadius = u48.CornerRadius

        return Frame_2
    end

    local u88 = makeCard(u48.CmPanelHeight, 1)
    u88.Visible = false
    local v6 = makeCard(u48.TodPanelHeight, 2)
    local v7 = v5 and makeCard(u48.PanelSize.Y.Offset, 3) or nil

    if not v5 then
        Offset = u48.TodPanelHeight
    else
        Offset = u48.PanelSize.Y.Offset

        if not Offset then
            Offset = u48.TodPanelHeight
        end
    end

    local UIScale = Instance.new("UIScale")
    UIScale.Parent = u44_2

    local function updateScale() -- Line: 467; upvalues: u48 (upval), UIScale (val)
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local ViewportSize = CurrentCamera.ViewportSize
        UIScale.Scale = math.clamp(math.min(ViewportSize.X / u48.ReferenceSize.X, ViewportSize.Y / u48.ReferenceSize.Y), u48.MinScale, u48.MaxScale)
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local ViewportSize = CurrentCamera.ViewportSize
        UIScale.Scale = math.clamp(math.min(ViewportSize.X / u48.ReferenceSize.X, ViewportSize.Y / u48.ReferenceSize.Y), u48.MinScale, u48.MaxScale)
    end

    local function bindViewport() -- Line: 476; upvalues: u26 (val), updateScale (val)
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            table.insert(u26, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateScale)))
        end
    end

    local CurrentCamera_2 = workspace.CurrentCamera

    if CurrentCamera_2 then
        table.insert(u26, ((CurrentCamera_2:GetPropertyChangedSignal("ViewportSize")):Connect(updateScale)))
    end

    table.insert(
        u26,
        ((workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
            -- Line: 483
            -- upvalues: u26 (val), updateScale (val), u48 (upval), UIScale (val)
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                table.insert(u26, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateScale)))
            end

            local CurrentCamera_2 = workspace.CurrentCamera

            if not CurrentCamera_2 then
                return
            end

            local ViewportSize = CurrentCamera_2.ViewportSize
            UIScale.Scale = math.clamp(math.min(ViewportSize.X / u48.ReferenceSize.X, ViewportSize.Y / u48.ReferenceSize.Y), u48.MinScale, u48.MaxScale)
        end))
    )

    if v5 then
        local v8 = UDim2.new(1, -24, 0, 16)
        v1 = UDim2.new(0, 12, 0, 8)
        local BoldFont = u48.BoldFont
        local v9 = Instance.new("TextLabel")
        v9.BackgroundTransparency = 1
        v9.Size = v8
        v9.Position = v1
        v9.Font = BoldFont or u48.Font
        v9.Text = "SUSPENSION TUNING"
        v9.TextColor3 = u48.TextColor
        v9.TextSize = 13
        v9.TextXAlignment = Enum.TextXAlignment.Left
        v9.Parent = v7
        v9.TextSize = 13
        v8 = a1.hullName or ""
        v1 = UDim2.new(1, -90, 0, 14)
        local v10, v11, v12 = UDim2.new(0, 12, 0, 26)
        v9 = Instance.new("TextLabel")
        v9.BackgroundTransparency = 1
        v9.Size = v1
        v9.Position = v10
        v9.Font = v11 or u48.Font
        v9.Text = v8
        v9.TextColor3 = v12 or u48.TextColor
        v9.TextSize = 13
        v9.TextXAlignment = Enum.TextXAlignment.Left
        v9.Parent = v7
        v9.TextSize = 11
        v9.TextColor3 = Color3.fromRGB(140, 140, 140)
    end

    local u270 = {}
    local u271 = {}
    local TimeSlider = u48.TimeSlider
    local u327 = makeSlider(
        v6,
        u26,
        4,
        TimeSlider,
        math.clamp(TimeSlider.default + (math.round(((math.clamp(u144 or game.Lighting.ClockTime, TimeSlider.min, TimeSlider.max)) - TimeSlider.default) / TimeSlider.step)) * TimeSlider.step, TimeSlider.min, TimeSlider.max),
        function(a1, a2) -- Line: 501; upvalues: u144 (upval), applyTodLighting (upval)
            u144 = a1 % 24
            game.Lighting.ClockTime = u144

            applyTodLighting(u144)
        end
    )

    table.insert(u270, u327)

    if u144 then
        game.Lighting.ClockTime = u144
        applyTodLighting(u144)
    end

    table.insert(
        u26,
        ((game.Lighting:GetPropertyChangedSignal("ClockTime")):Connect(function()
            -- Line: 514
            -- upvalues: ScreenGui (val), u144 (upval), applyTodLighting (upval), u327 (val)
            if not ScreenGui.Parent then
                return
            end

            if not u144 then
                u327.set(game.Lighting.ClockTime, false)
                return
            end

            if not (0.001 < (math.abs(game.Lighting.ClockTime - u144))) then
                return
            end

            game.Lighting.ClockTime = u144
            applyTodLighting(u144)
        end))
    )

    if v5 then
        v1 = 48

        for i, v in ipairs(u48.Sliders) do
            v2 = u25[v.key]
            v6 = makeSlider(
                v7,
                u26,
                v1,
                v,
                v2,
                function(a1, a2) -- Line: 532; upvalues: u25 (ref), v (val), u142 (upval)
                    u25[v.key] = a1

                    if u142 and u142.onChanged then
                        u142.onChanged(u25.stiffness, u25.damping, u25.rideheight, a2)
                    end
                end
            )

            table.insert(u270, v6)

            u271[v.key] = v6
            v1 = v1 + 44
        end
    end

    linkSelection(u270)

    local suspensiontoggle = game.ReplicatedStorage:FindFirstChild("suspensiontoggle")

    if not suspensiontoggle then
        u447 = Instance.new("TextButton")
        u447.Size = UDim2.new(0, 24, 0, 24)
        u447.BackgroundColor3 = u48.StepColor
        u447.BackgroundTransparency = 0.1
        u447.AutoButtonColor = true
        u447.Font = u48.BoldFont
        u447.TextSize = 14
        u447.TextColor3 = u48.TextColor
        local v13 = Instance.new("UICorner", u447)
        v13.CornerRadius = UDim.new(0, 4)
    else
        u447 = suspensiontoggle:Clone()
    end

    u447.Name = "suspensiontoggle"
    u447.Visible = true
    u447.Selectable = true
    u447.Active = true
    local ToggleSizeScale = u48.ToggleSizeScale
    local Size = u447.Size
    local new = UDim2.new
    local v14 = Size.X.Scale * ToggleSizeScale
    local v15 = math.round(Size.X.Offset * ToggleSizeScale)
    local v16 = Size.Y.Scale * ToggleSizeScale
    local v17 = Size.Y.Offset * ToggleSizeScale
    u447.Size = new(v14, v15, v16, (math.round(v17)))

    if u447:IsA("GuiButton") then
        u447:AddTag("clicksound")
    end

    u447.Parent = u44_2
    local img = u447:FindFirstChild("img", true)

    local function paintToggle() -- Line: 576; upvalues: img (val), u157 (upval)
        if img and img:IsA("GuiObject") then
            img.Rotation = if not u157 then 180 else 0
        end
    end

    local function applyCollapsed()
        -- Line: 583
        -- upvalues: Frame (val), u157 (upval), u44_2 (val), u48 (upval), u447 (ref), Offset (val), img (val)
        Frame.Visible = not u157

        if not u157 then
            u44_2.Position = u48.PanelPosition
            u447.AnchorPoint = Vector2.new(1, 0)
            u447.Position = UDim2.new(0, -u48.ToggleGap, 1, -Offset)
        else
            u44_2.Position = UDim2.new(1, -u48.CollapsedMargin, 1, -u48.CollapsedMargin)
            u447.AnchorPoint = Vector2.new(1, 1)
            u447.Position = UDim2.new(1, 0, 1, 0)
        end

        if img and img:IsA("GuiObject") then
            img.Rotation = if not u157 then 180 else 0
        end
    end

    applyCollapsed()

    local function setCollapsed(a1)
        -- Line: 600
        -- upvalues: u157 (upval), applyCollapsed (val), GuiService (upval), ScreenGui (val), u447 (ref), u270 (val)
        -- types: a1: boolean
        applyCollapsed()

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = a1 and u447 or u270[1] and u270[1].minus
        end
    end

    local u563 = 0

    local function activateToggle()
        -- Line: 611
        -- upvalues: u563 (ref), u157 (upval), applyCollapsed (val), GuiService (upval), ScreenGui (val), u447 (ref)
        -- upvalues: u270 (val)
        local v1 = os.clock()

        if v1 - u563 < 0.2 then
            return
        end

        u563 = v1
        u157 = not u157

        applyCollapsed()

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = u157 and u447 or u270[1] and u270[1].minus
        end
    end

    local function wireToggle(a1)
        -- Line: 619
        -- upvalues: activateToggle (val), u563 (ref), u157 (upval), applyCollapsed (val), GuiService (upval)
        -- upvalues: ScreenGui (val), u447 (ref), u270 (val)
        if a1:IsA("GuiButton") then
            a1.Activated:Connect(activateToggle)
            return
        end

        if a1:IsA("GuiObject") then
            a1.Active = true
            a1.InputBegan:Connect(function(a1)
                -- Line: 624
                -- upvalues: u563 (upval), u157 (upval), applyCollapsed (upval), GuiService (upval), ScreenGui (upval)
                -- upvalues: u447 (upval), u270 (upval)
                if a1.UserInputType ~= Enum.UserInputType.MouseButton1
                    and a1.UserInputType ~= Enum.UserInputType.Touch
                    and a1.KeyCode ~= Enum.KeyCode.ButtonA then
                    return
                end

                local v1 = os.clock()

                if v1 - u563 < 0.2 then
                    return
                end

                u563 = v1
                u157 = not u157

                applyCollapsed()

                local SelectedObject = GuiService.SelectedObject

                if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
                    GuiService.SelectedObject = u157 and u447 or u270[1] and u270[1].minus
                end
            end)
        end
    end

    wireToggle(u447)

    for i2, i3 in ipairs(u447:GetDescendants()) do
        wireToggle(i3)
    end

    local v18 = u270[2] or u270[1]
    u447.NextSelectionRight = v18.minus

    for i4, j in ipairs(u270) do
        j.minus.NextSelectionLeft = u447
    end

    v18 = nil
    v2 = nil

    if v5 then
        v17 = Instance.new("TextButton")
        v17.Size = UDim2.new(0, 56, 0, 18)
        v17.Position = UDim2.new(1, -68, 0, 6)
        v17.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        v17.BackgroundTransparency = 0.2
        v17.Font = u48.Font
        v17.Text = "Reset"
        v17.TextSize = 11
        v17.TextColor3 = u48.TextColor
        v17.Selectable = false

        v17:AddTag("clicksound")

        v17.Parent = v7
        v3 = Instance.new("UICorner", v17)
        v3.CornerRadius = UDim.new(0, 4)

        v17.Activated:Connect(function() -- Line: 658; upvalues: u48 (upval), u25 (ref), u271 (val), u142 (upval)
            for i, v in ipairs(u48.Sliders) do
                u25[v.key] = v.default
                u271[v.key].set(v.default, false)
            end

            if u142 and u142.onChanged then
                u142.onChanged(u25.stiffness, u25.damping, u25.rideheight, true)
            end
        end)

        if UserInputService.GamepadEnabled then
            v3 = if not u142 or not u142.focused then
                if not (GamepadService.GamepadCursorEnabled == true) then
                    "View: on-screen cursor"
                else
                    "View: tune with D-Pad"
            else
                "View: exit  -  D-Pad + (A) to adjust"
            v4 = UDim2.new(1, -24, 0, 14)
            local v19 = UDim2.new(0, 12, 1, -38)
            local Font_3 = u48.Font
            local HintColor = u48.HintColor
            v18 = Instance.new("TextLabel")
            v18.BackgroundTransparency = 1
            v18.Size = v4
            v18.Position = v19
            v18.Font = Font_3 or u48.Font
            v18.Text = v3
            v18.TextColor3 = HintColor or u48.TextColor
            v18.TextSize = 13
            v18.TextXAlignment = Enum.TextXAlignment.Left
            v18.Parent = v7
            v18.TextSize = 10
        end

        v3 = UDim2.new(1, -24, 0, 14)
        v4 = UDim2.new(0, 12, 1, -20)
        local Font_5 = u48.Font
        local StatusColor = u48.StatusColor
        v2 = Instance.new("TextLabel")
        v2.BackgroundTransparency = 1
        v2.Size = v3
        v2.Position = v4
        v2.Font = Font_5 or u48.Font
        v2.Text = ""
        v2.TextColor3 = StatusColor or u48.TextColor
        v2.TextSize = 13
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.Parent = v7
        v2.TextSize = 11
        v2.TextTruncate = Enum.TextTruncate.AtEnd
    end

    v3 = {
        focused = false,
        gui = ScreenGui,
        conns = u26,
        rows = u270,
        statusLabel = v2,
        hintLabel = v18,
        onChanged = a1.onChanged,
        values = u25,
        toggleBtn = u447,
    }
    u142 = v3

    if u44 then
        v3 = UDim2.new(1, -24, 0, 14)
        v4 = UDim2.new(0, 12, 0, 7)
        local BoldFont_2 = u48.BoldFont
        v2 = Instance.new("TextLabel")
        v2.BackgroundTransparency = 1
        v2.Size = v3
        v2.Position = v4
        v2.Font = BoldFont_2 or u48.Font
        v2.Text = "ENEMY COUNTERMEASURES"
        v2.TextColor3 = u48.TextColor
        v2.TextSize = 13
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.Parent = u88
        v2.TextSize = 13
        local Frame_2 = Instance.new("Frame")
        Frame_2.BackgroundTransparency = 1
        Frame_2.Position = UDim2.new(0, 0, 0, 24)
        Frame_2.Size = UDim2.new(1, 0, 1, -24)
        Frame_2.Parent = u88
        v18 = Instance.new("UIPadding")
        v18.PaddingTop = UDim.new(0, 6)
        v18.PaddingBottom = UDim.new(0, 6)
        v18.PaddingLeft = UDim.new(0, 6)
        v18.PaddingRight = UDim.new(0, 6)
        v18.Parent = Frame_2
        local u897 = Instance.new("UIGridLayout")
        u897.FillDirection = Enum.FillDirection.Horizontal
        u897.SortOrder = Enum.SortOrder.LayoutOrder
        u897.CellPadding = UDim2.new(0, u48.CmButtonPadding, 0, 0)
        u897.Parent = Frame_2
        local u913 = game.ReplicatedStorage:FindFirstChild("countermeasuretoggle")
        local u914 = {}

        local function paintCm(a1, a2, a3) -- Line: 717; upvalues: u48 (upval)
            local v1

            if not a2 then
                local AccentColor = a3 and u48.AccentColor or u48.StepColor
                a1.BackgroundColor3 = AccentColor
                local PanelColor = a3 and u48.PanelColor or u48.CmOffTextColor
                a1.TextColor3 = PanelColor

                return
            end

            for k, v in pairs({on = a3, bg_on = a3, off = not a3, bg_off = not a3}) do
                v1 = a1:FindFirstChild(k)

                if v1 then
                    if v1:IsA("GuiObject") then
                        v1.Visible = v
                    elseif v1:IsA("UIStroke") then
                        v1.Enabled = v
                    end
                end
            end
        end

        local function makeCmButton(a1) -- Line: 735; upvalues: u913 (val), u48 (upval)
            local v1

            if not u913 then
                v1 = Instance.new("TextButton")
                v1.BackgroundTransparency = 0.1
                v1.AutoButtonColor = true
                v1.Font = u48.BoldFont
                v1.TextSize = 12
                v1.Text = a1.label
                local v2 = Instance.new("UICorner", v1)
                v2.CornerRadius = UDim.new(0, 4)
            else
                local type = (u913:Clone()):FindFirstChild("type")

                if type and type:IsA("TextLabel") then
                    type.Text = a1.label
                end
            end

            v1.Visible = true
            v1.Selectable = true

            if v1:IsA("GuiButton") then
                v1:AddTag("clicksound")
            end

            return v1
        end

        u44.start(function(a1)
            -- Line: 761
            -- upvalues: u142 (upval), ScreenGui (val), u914 (val), u88 (val), u897 (val), u48 (upval), u913 (val)
            -- upvalues: makeCmButton (val), u327 (val), paintCm (val), u44 (upval), Frame_2 (val)
            if u142 and u142.gui == ScreenGui and ScreenGui.Parent then
                for i, v in ipairs(u914) do
                    v:Destroy()
                end

                table.clear(u914)

                local v1 = #a1
                u88.Visible = v1 > 0

                if v1 == 0 then
                    return
                end

                u897.CellSize = UDim2.new(1 / v1, -math.ceil(u48.CmButtonPadding * (v1 - 1) / v1), 1, 0)

                for i2, i3 in ipairs(a1) do
                    if u913 ~= nil then
                        u70 = true
                    else
                        local u70 = false
                    end

                    local u74 = makeCmButton(i3)
                    u74.LayoutOrder = i2
                    u74.NextSelectionDown = u327.minus

                    paintCm(u74, u70, u44.isEnabled(i3.key))

                    u74.Parent = Frame_2

                    if not u74:IsA("GuiButton") then
                        u74.InputBegan:Connect(function(a1)
                            -- Line: 793
                            -- upvalues: u44 (upval), i3 (val), paintCm (upval), u74 (val), u70 (val)
                            if a1.UserInputType == Enum.UserInputType.MouseButton1
                                or a1.UserInputType == Enum.UserInputType.Touch then
                                local v1 = not u44.isEnabled(i3.key)
                                u44.setEnabled(i3.key, v1)
                                paintCm(u74, u70, v1)
                            end
                        end)
                    else
                        u74.Activated:Connect(function()
                            -- Line: 784
                            -- upvalues: u44 (upval), i3 (val), paintCm (upval), u74 (val), u70 (val)
                            local v1 = not u44.isEnabled(i3.key)
                            u44.setEnabled(i3.key, v1)
                            paintCm(u74, u70, v1)
                        end)
                    end

                    table.insert(u914, u74)
                end

                u327.minus.NextSelectionUp = u914[1]
                u327.plus.NextSelectionUp = u914[#u914]
            end
        end)
    end

    local FocusButton = u48.FocusButton
    ContextActionService:BindAction(
        "SuspTunerToggle",
        function(a1, a2) -- Line: 807; upvalues: cycleGamepadMode (upval)
            if a2 == Enum.UserInputState.Begin then
                cycleGamepadMode()
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        FocusButton
    )

    u142.focusBound = true
    table.insert(u26, ((GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(refreshHint)))

    table.insert(
        u26,
        ((GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
            -- Line: 817
            -- upvalues: u142 (upval), GuiService (upval), GamepadService (upval)
            if u142 and u142.focused then
                local SelectedObject = GuiService.SelectedObject

                if not SelectedObject
                    or not u142.gui
                    or not SelectedObject:IsDescendantOf(u142.gui) then
                    u142.focused = false

                    if shared.testDriveNavClaim then
                        shared.testDriveNavClaim("susptuner", false)
                    end

                    if u142 and u142.hintLabel then
                        u142.hintLabel.Text = if not u142 or not u142.focused then
                            if not (GamepadService.GamepadCursorEnabled == true) then
                                "View: on-screen cursor"
                            else
                                "View: tune with D-Pad"
                        else
                            "View: exit  -  D-Pad + (A) to adjust"
                    end
                end
            end
        end))
    )
end

return u141