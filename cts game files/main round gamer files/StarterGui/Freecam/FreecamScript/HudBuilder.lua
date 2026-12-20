-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.HudBuilder
-- Decompile time: 96.16 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local v1 = {}
local u15 = Color3.fromRGB(8, 8, 12)
local u20 = Color3.fromRGB(255, 200, 60)
local u25 = Color3.fromRGB(220, 220, 228)
local u30 = Color3.fromRGB(90, 90, 102)
local u35 = Color3.fromRGB(36, 36, 46)
local u40 = Color3.fromRGB(26, 26, 34)
local u45 = Color3.fromRGB(60, 50, 10)

local function lbl(a1, a2, a3, a4, a5, a6) -- Line: 26; upvalues: u25 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = a2
    TextLabel.TextSize = a3 or 14
    TextLabel.TextColor3 = a4 or u25
    TextLabel.Font = a6 or Enum.Font.Code
    TextLabel.TextXAlignment = a5 or Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Parent = a1

    return TextLabel
end

local function frm(a1, a2, a3) -- Line: 37
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a2 or Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = a3 or 0
    Frame.BorderSizePixel = 0
    Frame.Parent = a1

    return Frame
end

local function flowSep(a1, a2) -- Line: 46; upvalues: u35 (val)
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = u35 or Color3.new(0, 0, 0)
    v1.BackgroundTransparency = 0
    v1.BorderSizePixel = 0
    v1.Parent = a1
    v1.Size = UDim2.new(0, 1, 0, 40)
    v1.LayoutOrder = a2
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = UDim2.new(0, 0, 0.5, 0)

    return v1
end

local function stat(a1, a2, a3, a4, a5, a6) -- Line: 55; upvalues: u30 (val), u25 (val)
    local v1 = Color3.new()
    local v2 = Instance.new("Frame")
    v2.BackgroundColor3 = v1 or Color3.new(0, 0, 0)
    v2.BackgroundTransparency = 1
    v2.BorderSizePixel = 0
    v2.Parent = a1
    v2.Size = UDim2.new(0, a3, 1, 0)
    v2.LayoutOrder = a2
    local Left = Enum.TextXAlignment.Left
    local GothamBold = Enum.Font.GothamBold
    v1 = Instance.new("TextLabel")
    v1.BackgroundTransparency = 1
    v1.Text = a4
    v1.TextSize = 9
    v1.TextColor3 = u30 or u25
    v1.Font = GothamBold or Enum.Font.Code
    v1.TextXAlignment = Left or Enum.TextXAlignment.Left
    v1.TextYAlignment = Enum.TextYAlignment.Center
    v1.Parent = v2
    v1.Size = UDim2.new(1, 0, 0.38, 0)
    v1.Position = UDim2.new(0, 0, 0.1, 0)
    local Left_3 = Enum.TextXAlignment.Left
    local GothamBold_2 = Enum.Font.GothamBold
    v1 = Instance.new("TextLabel")
    v1.BackgroundTransparency = 1
    v1.Text = a5
    v1.TextSize = 14
    v1.TextColor3 = a6 or u25 or u25
    v1.Font = GothamBold_2 or Enum.Font.Code
    v1.TextXAlignment = Left_3 or Enum.TextXAlignment.Left
    v1.TextYAlignment = Enum.TextYAlignment.Center
    v1.Parent = v2
    v1.Size = UDim2.new(1, 0, 0.52, 0)
    v1.Position = UDim2.new(0, 0, 0.42, 0)

    return v1, v2
end

local function inputBox(a1, a2, a3) -- Line: 69; upvalues: u40 (val), u30 (val)
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = u40 or Color3.new(0, 0, 0)
    v1.BackgroundTransparency = 0.25
    v1.BorderSizePixel = 0
    v1.Parent = a1
    v1.Size = UDim2.new(0, a2, 0, 34)
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = UDim2.new(0, 0, 0.5, 0)
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0, 4)
    local TextBox = Instance.new("TextBox")
    TextBox.BackgroundTransparency = 1
    TextBox.Size = UDim2.new(1, -4, 1, 0)
    TextBox.Position = UDim2.new(0, 2, 0, 0)
    TextBox.Text = a3
    TextBox.TextSize = 13
    TextBox.TextColor3 = u30
    TextBox.Font = Enum.Font.Code
    TextBox.TextXAlignment = Enum.TextXAlignment.Center
    TextBox.TextYAlignment = Enum.TextYAlignment.Center
    TextBox.ClearTextOnFocus = true
    TextBox.Parent = v1

    return TextBox, v1
end

local u51 = {
    {header = "START HERE", items = {{"Alt + P", "Toggle freecam on/off"}}},
    {
        header = "FLY THE CAMERA",
        items = {
            {"WASD", "Move horizontally"},
            {"E / Q", "Up / Down"},
            {"Mouse", "Look around"},
            {"Hold Shift", "Slow down everything"},
            {"Up / Down", "Move speed"},
            {"X / Z", "Roll left / right"},
            {"L", "Local vs World panning"},
        },
    },
    {
        header = "ZOOM & FOCUS",
        items = {{"Scroll", "Zoom (FOV)"}, {"+ / -", "Zoom speed"}, {"Ctrl+Scroll", "DOF focus distance"}},
    },
    {header = "FRAMING", items = {{"N", "Letterbox bars"}, {"O", "Rule-of-thirds grid"}}},
    {
        header = "TARGET MODES (aim at a vehicle first)",
        items = {
            {"F", "Trail: locked behind it"},
            {"H", "Follow: track from afar"},
            {"G", "Chase: orbit close"},
            {"B", "Flyby: preview & launch"},
            {"Enter or E", "Commit Flyby"},
            {"Shift+Bksp", "Stop tracking, go free"},
        },
    },
    {
        header = "STANDALONE MODES",
        items = {
            {"V", "Walk on the ground"},
            {"J", "Turntable spin"},
            {"K (tap)", "Enter / exit GoPro"},
            {"K K", "Lock GoPro movement"},
            {"End", "Projectile follow"},
        },
    },
    {header = "VEHICLES", items = {{", / .", "Prev / Next vehicle"}, {"M", "Toggle team labels"}}},
    {
        header = "PATH MODE",
        items = {
            {"Y (tap)", "Drop a node here"},
            {"Y (hold)", "Commit nodes, fly path"},
            {"T", "Clear all nodes"},
        },
    },
    {
        header = "BOOKMARKS (camera presets)",
        items = {{"Alt + 1-0", "Save current view"}, {"1-0", "Recall saved view"}},
    },
    {
        header = "TUNING (type a number, press Enter)",
        items = {
            {"PAN SPEED", "Lower = smoother look"},
            {"ZOOM SPEED", "Lower = smoother zoom"},
            {"SHAKE INT", "0 (off) to 1 (full)"},
            {"SWAY INT", "0 (off) to 10 (heavy)"},
            {"HEIGHT", "Min camera Y, meters"},
            {"[ / ]", "Adjust pan speed"},
            {"; (toggle)", "Use current Y as min"},
            {"Shift+;", "Clear min height"},
        },
    },
}

function v1.Build(a1, a2, a3)
    -- Line: 183
    -- upvalues: Players (val), u15 (val), u20 (val), u25 (val), flowSep (val), u30 (val), stat (val), inputBox (val)
    -- upvalues: u45 (val), u40 (val), u51 (val), UserInputService (val)
    local Code_11, GothamBold_10, Left_18, col, group, header, max, min, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = {}
    local spring = a3

    if spring then
        spring = a3.spring
    end

    if not a3 then
        min = 0.1
    else
        min = a3.min

        if not min then
            min = 0.1
        end
    end

    if not a3 then
        max = 20
    else
        max = a3.max

        if not max then
            max = 20
        end
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local u1935 = Instance.new("ScreenGui")
    u1935.Name = "FreecamHUD"
    u1935.ResetOnSpawn = false
    u1935.DisplayOrder = 999
    u1935.IgnoreGuiInset = true
    u1935.Parent = PlayerGui
    local u1973 = Instance.new("Frame")
    u1973.BackgroundColor3 = u15 or Color3.new(0, 0, 0)
    u1973.BackgroundTransparency = 0
    u1973.BorderSizePixel = 0
    u1973.Parent = u1935
    u1973.Size = UDim2.new(1, 0, 0, 56)
    u1973.Position = UDim2.new(0, 0, 1, -56)
    u1973.Visible = false
    u1973.ClipsDescendants = true
    local v13 = u20
    local v14 = Instance.new("Frame")
    v14.BackgroundColor3 = v13 or Color3.new(0, 0, 0)
    v14.BackgroundTransparency = 0
    v14.BorderSizePixel = 0
    v14.Parent = u1973
    v14.Size = UDim2.new(1, 0, 0, 1)
    v13 = Color3.new(0, 0, 0)
    v14 = Instance.new("Frame")
    v14.BackgroundColor3 = v13 or Color3.new(0, 0, 0)
    v14.BackgroundTransparency = 0.6
    v14.BorderSizePixel = 0
    v14.Parent = u1973
    v14.Size = UDim2.new(1, 0, 0, 3)
    v14.Position = UDim2.new(0, 0, 0, 1)
    v13 = Color3.new()
    v14 = Instance.new("Frame")
    v14.BackgroundColor3 = v13 or Color3.new(0, 0, 0)
    v14.BackgroundTransparency = 1
    v14.BorderSizePixel = 0
    v14.Parent = u1973
    v14.Size = UDim2.new(1, -76, 1, -4)
    v14.Position = UDim2.new(0, 8, 0, 2)
    v14.ClipsDescendants = true
    local v15 = Color3.new()
    v13 = Instance.new("Frame")
    v13.BackgroundColor3 = v15 or Color3.new(0, 0, 0)
    v13.BackgroundTransparency = 1
    v13.BorderSizePixel = 0
    v13.Parent = v14
    v13.Size = UDim2.new(0, 10, 1, 0)
    v13.AnchorPoint = Vector2.new(0, 0.5)
    v13.Position = UDim2.new(0, 0, 0.5, 0)
    v15 = Instance.new("UIScale", v13)
    local v16 = Instance.new("UIListLayout", v13)
    v16.FillDirection = Enum.FillDirection.Horizontal
    v16.SortOrder = Enum.SortOrder.LayoutOrder
    v16.VerticalAlignment = Enum.VerticalAlignment.Center
    v16.HorizontalAlignment = Enum.HorizontalAlignment.Left
    v16.Padding = UDim.new(0, 14)
    local v17 = Color3.new()
    v16 = Instance.new("Frame")
    v16.BackgroundColor3 = v17 or Color3.new(0, 0, 0)
    v16.BackgroundTransparency = 1
    v16.BorderSizePixel = 0
    v16.Parent = v13
    v16.Size = UDim2.new(0, 96, 1, 0)
    v16.LayoutOrder = 1
    local v18 = u20
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v18 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 0
    v17.BorderSizePixel = 0
    v17.Parent = v16
    v17.Size = UDim2.new(0, 4, 1, -8)
    v17.Position = UDim2.new(0, 0, 0, 4)
    v18 = u20
    local Left = Enum.TextXAlignment.Left
    local GothamBold = Enum.Font.GothamBold
    v17 = Instance.new("TextLabel")
    v17.BackgroundTransparency = 1
    v17.Text = "FREECAM"
    v17.TextSize = 12
    v17.TextColor3 = v18 or u25
    v17.Font = GothamBold or Enum.Font.Code
    v17.TextXAlignment = Left or Enum.TextXAlignment.Left
    v17.TextYAlignment = Enum.TextYAlignment.Center
    v17.Parent = v16
    v17.Size = UDim2.new(1, -12, 1, 0)
    v17.Position = UDim2.new(0, 12, 0, 0)
    v18 = flowSep(v13, 2)
    v18.LayoutOrder = 2
    v18 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v18 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 3
    v18 = u30
    local Left_3 = Enum.TextXAlignment.Left
    local GothamBold_2 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "MODE"
    v16.TextSize = 9
    v16.TextColor3 = v18 or u25
    v16.Font = GothamBold_2 or Enum.Font.Code
    v16.TextXAlignment = Left_3 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0.38, 0)
    v16.Position = UDim2.new(0, 0, 0.1, 0)
    local v19 = u20
    local Left_5 = Enum.TextXAlignment.Left
    local GothamBold_3 = Enum.Font.GothamBold
    v18 = Instance.new("TextLabel")
    v18.BackgroundTransparency = 1
    v18.Text = "FREE"
    v18.TextSize = 15
    v18.TextColor3 = v19 or u25
    v18.Font = GothamBold_3 or Enum.Font.Code
    v18.TextXAlignment = Left_5 or Enum.TextXAlignment.Left
    v18.TextYAlignment = Enum.TextYAlignment.Center
    v18.Parent = v17
    v12.modeVal = v18
    v12.modeVal.Size = UDim2.new(1, 0, 0.52, 0)
    v12.modeVal.Position = UDim2.new(0, 0, 0.42, 0)
    v18 = flowSep(v13, 4)
    v18.LayoutOrder = 4
    v12.speedVal = stat(v13, 5, 70, "SPEED", "1.00")
    v18 = flowSep(v13, 6)
    v18.LayoutOrder = 6
    v12.fovVal = stat(v13, 7, 56, "FOV", "70deg")
    v18 = flowSep(v13, 8)
    v18.LayoutOrder = 8
    v12.rollVal = stat(v13, 9, 64, "ROLL", "0.0deg")
    v18 = flowSep(v13, 10)
    v18.LayoutOrder = 10
    v12.spaceVal = stat(v13, 11, 68, "PAN", "LOCAL", u20)
    v18 = flowSep(v13, 12)
    v18.LayoutOrder = 12
    v12.shakeVal = stat(v13, 13, 56, "SHAKE", "ON")
    v18 = flowSep(v13, 14)
    v18.LayoutOrder = 14
    v12.orbitVal = stat(v13, 15, 56, "ORBIT", "-", u30)
    v18 = flowSep(v13, 16)
    v18.LayoutOrder = 16
    v18 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v18 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 17
    v18 = u30
    local Left_7 = Enum.TextXAlignment.Left
    local GothamBold_4 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "PAN SPEED"
    v16.TextSize = 9
    v16.TextColor3 = v18 or u25
    v16.Font = GothamBold_4 or Enum.Font.Code
    v16.TextXAlignment = Left_7 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0, 12)
    v16.Position = UDim2.new(0, 0, 0, 4)
    local u613, u614 = inputBox(v17, 50, string.format("%.2f", a2.panStiffness))
    u614.Position = UDim2.new(0, 0, 0, 18)
    u614.AnchorPoint = Vector2.new(0, 0)
    v12.panBox = u613
    v12.panBoxBg = u614

    u613.Focused:Connect(function() -- Line: 281; upvalues: u613 (val), u20 (upval), u614 (val), u45 (upval)
        u613.TextColor3 = u20
        u614.BackgroundColor3 = u45
    end)

    u613.FocusLost:Connect(function()
        -- Line: 285
        -- upvalues: u613 (val), a2 (val), a1 (val), u30 (upval), u614 (val), u40 (upval)
        local v1 = tonumber(u613.Text)

        if v1 then
            a2.panStiffness = math.clamp(v1, 0.1, 10)
            a1.f = a2.panStiffness
        end

        u613.Text = string.format("%.2f", a2.panStiffness)
        u613.TextColor3 = u30
        u614.BackgroundColor3 = u40
    end)

    local v20 = flowSep(v13, 18)
    v20.LayoutOrder = 18
    v20 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v20 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 19
    v20 = u30
    local Left_9 = Enum.TextXAlignment.Left
    local GothamBold_5 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "ZOOM SPEED"
    v16.TextSize = 9
    v16.TextColor3 = v20 or u25
    v16.Font = GothamBold_5 or Enum.Font.Code
    v16.TextXAlignment = Left_9 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0, 12)
    v16.Position = UDim2.new(0, 0, 0, 4)
    local u751, u752 = inputBox(v17, 50, string.format("%.2f", a2.fovStiffness))
    u752.Position = UDim2.new(0, 0, 0, 18)
    u752.AnchorPoint = Vector2.new(0, 0)
    v12.zoomBox = u751
    v12.zoomBoxBg = u752

    u751.Focused:Connect(function() -- Line: 311; upvalues: u751 (val), u20 (upval), u752 (val), u45 (upval)
        u751.TextColor3 = u20
        u752.BackgroundColor3 = u45
    end)

    u751.FocusLost:Connect(function()
        -- Line: 315
        -- upvalues: u751 (val), a2 (val), min (val), max (val), spring (val), u30 (upval), u752 (val), u40 (upval)
        local v1 = tonumber(u751.Text)

        if v1 then
            a2.fovStiffness = math.clamp(v1, min, max)

            if spring then
                spring.f = a2.fovStiffness
            end
        end

        u751.Text = string.format("%.2f", a2.fovStiffness)
        u751.TextColor3 = u30
        u752.BackgroundColor3 = u40
    end)

    local v21 = flowSep(v13, 20)
    v21.LayoutOrder = 20
    v21 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v21 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 21
    v21 = u30
    local Left_11 = Enum.TextXAlignment.Left
    local GothamBold_6 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "SHAKE INT"
    v16.TextSize = 9
    v16.TextColor3 = v21 or u25
    v16.Font = GothamBold_6 or Enum.Font.Code
    v16.TextXAlignment = Left_11 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0, 12)
    v16.Position = UDim2.new(0, 0, 0, 4)
    local u947, u948 = inputBox(v17, 50, string.format("%.2f", a2.shakeIntensity))
    u948.Position = UDim2.new(0, 0, 0, 18)
    u948.AnchorPoint = Vector2.new(0, 0)
    v12.shakeIntBox = u947
    v12.shakeIntBoxBg = u948

    u947.Focused:Connect(function() -- Line: 341; upvalues: u947 (val), u20 (upval), u948 (val), u45 (upval)
        u947.TextColor3 = u20
        u948.BackgroundColor3 = u45
    end)

    u947.FocusLost:Connect(function()
        -- Line: 345
        -- upvalues: u947 (val), a2 (val), u30 (upval), u948 (val), u40 (upval)
        local v1 = tonumber(u947.Text)

        if v1 then
            a2.shakeIntensity = math.clamp(v1, 0, 1)
        end

        u947.Text = string.format("%.2f", a2.shakeIntensity)
        u947.TextColor3 = u30
        u948.BackgroundColor3 = u40
    end)

    local v22 = flowSep(v13, 22)
    v22.LayoutOrder = 22
    v22 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v22 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 23
    v22 = u30
    local Left_13 = Enum.TextXAlignment.Left
    local GothamBold_7 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "SWAY INT"
    v16.TextSize = 9
    v16.TextColor3 = v22 or u25
    v16.Font = GothamBold_7 or Enum.Font.Code
    v16.TextXAlignment = Left_13 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0, 12)
    v16.Position = UDim2.new(0, 0, 0, 4)
    local u1059, u1060 = inputBox(v17, 50, string.format("%.2f", a2.swayIntensity))
    u1060.Position = UDim2.new(0, 0, 0, 18)
    u1060.AnchorPoint = Vector2.new(0, 0)
    v12.swayIntBox = u1059
    v12.swayIntBoxBg = u1060

    u1059.Focused:Connect(function() -- Line: 370; upvalues: u1059 (val), u20 (upval), u1060 (val), u45 (upval)
        u1059.TextColor3 = u20
        u1060.BackgroundColor3 = u45
    end)

    u1059.FocusLost:Connect(function()
        -- Line: 374
        -- upvalues: u1059 (val), a2 (val), u30 (upval), u1060 (val), u40 (upval)
        local v1 = tonumber(u1059.Text)

        if v1 then
            a2.swayIntensity = math.clamp(v1, 0, 10)
        end

        u1059.Text = string.format("%.2f", a2.swayIntensity)
        u1059.TextColor3 = u30
        u1060.BackgroundColor3 = u40
    end)

    local v23 = flowSep(v13, 24)
    v23.LayoutOrder = 24
    v23 = Color3.new()
    v17 = Instance.new("Frame")
    v17.BackgroundColor3 = v23 or Color3.new(0, 0, 0)
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.Parent = v13
    v17.Size = UDim2.new(0, 96, 1, 0)
    v17.LayoutOrder = 25
    v23 = u30
    local Left_15 = Enum.TextXAlignment.Left
    local GothamBold_8 = Enum.Font.GothamBold
    v16 = Instance.new("TextLabel")
    v16.BackgroundTransparency = 1
    v16.Text = "HEIGHT"
    v16.TextSize = 9
    v16.TextColor3 = v23 or u25
    v16.Font = GothamBold_8 or Enum.Font.Code
    v16.TextXAlignment = Left_15 or Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.Parent = v17
    v16.Size = UDim2.new(1, 0, 0, 12)
    v16.Position = UDim2.new(0, 0, 0, 4)
    local u1164, u1165 = inputBox(v17, 64, "0m")
    u1165.Position = UDim2.new(0, 0, 0, 18)
    u1165.AnchorPoint = Vector2.new(0, 0)
    v12.heightBox = u1164
    v12.heightBoxBg = u1165

    u1164.Focused:Connect(function() -- Line: 398; upvalues: u1164 (val), u20 (upval), u1165 (val), u45 (upval)
        u1164.TextColor3 = u20
        u1165.BackgroundColor3 = u45
    end)

    u1164.FocusLost:Connect(function() -- Line: 402; upvalues: u1164 (val), a2 (val)
        local v1 = tonumber((u1164.Text:gsub("[^%d%.%-]", "")))

        if v1 then
            if not (v1 <= 0) then
                a2.minHeightEnabled = true
                a2.minHeight = v1 * 3.57
            else
                a2.minHeightEnabled = false
                a2.minHeight = 0
            end
        end

        u1164.Text = string.format("%.2fm", (a2.minHeight or 0) / 3.57)
    end)

    local v24 = flowSep(v13, 26)
    v24.LayoutOrder = 26
    v12.flow = v13
    v24 = u30
    local Right = Enum.TextXAlignment.Right
    local GothamBold_9 = Enum.Font.GothamBold
    v17 = Instance.new("TextLabel")
    v17.BackgroundTransparency = 1
    local v25 = v24 or u25
    v17.Text = "` CONTROLS"
    v17.TextSize = 10
    v17.TextColor3 = v25
    v17.Font = GothamBold_9 or Enum.Font.Code
    v17.TextXAlignment = Right or Enum.TextXAlignment.Left
    v17.TextYAlignment = Enum.TextYAlignment.Center
    v17.Parent = v13
    v17.Size = UDim2.new(0, 90, 1, 0)
    v17.LayoutOrder = 999
    v17 = {0, 0, 0}
    v16 = {}

    for i, v in ipairs(u51) do
        v25 = #v.items * 24 + 28 + 8
        v1 = 1
        v2 = v17[1]

        if v17[2] < v2 then
            v1 = 2
            v2 = v17[2]
        end

        if v17[3] < v2 then
            v1 = 3
            v2 = v17[3]
        end

        table.insert(
            v16,
            {col = v1, y = v17[v1], group = v}
        )

        v17[v1] = v17[v1] + v25
    end

    v24 = 0

    for i2, i3 in ipairs(v17) do
        if v24 < i3 then
            v24 = i3
        end
    end

    v17 = v24 + 20
    local u1778 = Instance.new("Frame")
    u1778.BackgroundColor3 = u15 or Color3.new(0, 0, 0)
    u1778.BackgroundTransparency = 0.08
    u1778.BorderSizePixel = 0
    u1778.Parent = u1935
    u1778.AnchorPoint = Vector2.new(0, 1)
    u1778.Size = UDim2.new(0, 940, 0, v17)
    u1778.Position = UDim2.new(0, 8, 1, -60)
    u1778.Visible = false
    local v26 = Instance.new("UIScale", u1778)
    local v27 = u20
    local v28 = Instance.new("Frame")
    v28.BackgroundColor3 = v27 or Color3.new(0, 0, 0)
    v28.BackgroundTransparency = 0
    v28.BorderSizePixel = 0
    v28.Parent = u1778
    v28.Size = UDim2.new(1, 0, 0, 1)

    for i4, j in ipairs(v16) do
        col = j.col
        v3 = 10 + j.y
        v4 = 10 + (col - 1) * 310
        group = j.group
        v6 = Color3.fromRGB(14, 14, 18)
        v5 = Instance.new("Frame")
        v5.BackgroundColor3 = v6 or Color3.new(0, 0, 0)
        v5.BackgroundTransparency = 0
        v5.BorderSizePixel = 0
        v5.Parent = u1778
        v5.Size = UDim2.new(0, 300, 0, 24)
        v5.Position = UDim2.new(0, v4, 0, v3)
        v7 = u20
        v6 = Instance.new("Frame")
        v6.BackgroundColor3 = v7 or Color3.new(0, 0, 0)
        v6.BackgroundTransparency = 0
        v6.BorderSizePixel = 0
        v6.Parent = v5
        v6.Size = UDim2.new(0, 2, 1, 0)
        v6.Position = UDim2.new(0, 0, 0, 0)
        header = group.header
        v8 = u20
        Left_18 = Enum.TextXAlignment.Left
        GothamBold_10 = Enum.Font.GothamBold
        v6 = Instance.new("TextLabel")
        v6.BackgroundTransparency = 1
        v9 = v8 or u25
        v6.Text = header
        v6.TextSize = 10
        v6.TextColor3 = v9
        v6.Font = GothamBold_10 or Enum.Font.Code
        v6.TextXAlignment = Left_18 or Enum.TextXAlignment.Left
        v6.TextYAlignment = Enum.TextYAlignment.Center
        v6.Parent = v5
        v6.Size = UDim2.new(1, -10, 1, 0)
        v6.Position = UDim2.new(0, 10, 0, 0)

        for i5, k in ipairs(group.items) do
            v9 = Color3.new(0, 0, 0)
            v5 = Instance.new("Frame")
            v5.BackgroundColor3 = v9 or Color3.new(0, 0, 0)
            v5.BackgroundTransparency = 1
            v5.BorderSizePixel = 0
            v5.Parent = u1778
            v5.Size = UDim2.new(0, 300, 0, 24)
            v5.Position = UDim2.new(0, v4, 0, v3 + 28 + (i5 - 1) * 24)

            if i5 % 2 == 0 then
                v9 = Color3.fromRGB(255, 255, 255)
                v6 = Instance.new("Frame")
                v6.BackgroundColor3 = v9 or Color3.new(0, 0, 0)
                v6.BackgroundTransparency = 0.97
                v6.BorderSizePixel = 0
                v6.Parent = v5
                v6.Size = UDim2.new(1, 0, 1, 0)
            end

            v10 = k[1]
            v11 = u20
            v9 = Instance.new("TextLabel")
            v9.BackgroundTransparency = 1
            v9.Text = v10
            v9.TextSize = 12
            v9.TextColor3 = v11 or u25
            v9.Font = Enum.Font.Code
            v9.TextXAlignment = Enum.TextXAlignment.Left
            v9.TextYAlignment = Enum.TextYAlignment.Center
            v9.Parent = v5
            v10 = UDim2.new(0, 96, 1, 0)
            v11 = UDim2.new(0, 8, 0, 0)
            Code_11 = Enum.Font.Code
            v9.Size = v10
            v9.Position = v11
            v9.Font = Code_11
            v10 = k[2]
            v11 = u30
            v9 = Instance.new("TextLabel")
            v9.BackgroundTransparency = 1
            v9.Text = v10
            v9.TextSize = 12
            v9.TextColor3 = v11 or u25
            v9.Font = Enum.Font.Code
            v9.TextXAlignment = Enum.TextXAlignment.Left
            v9.TextYAlignment = Enum.TextYAlignment.Center
            v9.Parent = v5
            v10 = UDim2.new(0, 196, 1, 0)
            v11 = UDim2.new(0, 104, 0, 0)
            v9.Size = v10
            v9.Position = v11
        end
    end

    UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 500; upvalues: u1935 (val), u1778 (val), u1973 (val)
        if a2 then
            return
        end

        if u1935 and u1935.Parent then
            if a1.KeyCode == Enum.KeyCode.Backquote
                or a1.KeyCode == Enum.KeyCode.Tab then
                u1778.Visible = not u1778.Visible and u1973.Visible
            end
        end
    end)

    v16 = Instance.new("TextButton")
    v16.Name = "HudHideToggle"
    v16.AnchorPoint = Vector2.new(1, 1)
    v16.Size = UDim2.new(0, 46, 0, 24)
    v16.Position = UDim2.new(1, -8, 1, -16)
    v16.BackgroundColor3 = u40
    v16.BorderSizePixel = 0
    v16.AutoButtonColor = true
    v16.Font = Enum.Font.GothamBold
    v16.TextSize = 10
    v16.TextColor3 = u20
    v16.Text = "HIDE"
    v16.ZIndex = 5
    v16.Parent = u1935
    v27 = Instance.new("UICorner", v16)
    v27.CornerRadius = UDim.new(0, 3)

    return {
        hudGui = u1935,
        hudBar = u1973,
        hudOverlay = u1778,
        hudEls = v12,
        hideBtn = v16,
        flow = v13,
        flowClip = v14,
        flowScale = v15,
        overlayScale = v26,
        overlaySize = Vector2.new(940, v17),
    }
end

function v1.Fit(a1) -- Line: 541
    if a1 and a1.flow and a1.flowClip and a1.flowScale then
        if not a1.flow.Parent then
            return
        end

        local v1 = 0
        local v2 = 0

        for i, v in ipairs(a1.flow:GetChildren()) do
            if v:IsA("GuiObject") and v.Visible then
                v1 = v1 + v.Size.X.Offset
                v2 = v2 + 1
            end
        end

        if v2 > 1 then
            v1 = v1 + (v2 - 1) * 14
        end

        if v1 <= 0 then
            return
        end

        a1.flow.Size = UDim2.new(0, v1, 1, 0)
        local X = a1.flowClip.AbsoluteSize.X
        local flowScale = a1.flowScale
        local v3 = X > 0 and math.clamp(X / v1, 0.45, 1) or 1
        flowScale.Scale = v3

        if a1.overlayScale and a1.overlaySize and a1.hudGui then
            local AbsoluteSize = a1.hudGui.AbsoluteSize
            local X_2 = a1.overlaySize.X
            local Y = a1.overlaySize.Y
            v1 = 1

            if X_2 > 0 and Y > 0 and 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                v1 = math.min((AbsoluteSize.X - 16) / X_2, (AbsoluteSize.Y - 72) / Y, 1)
            end

            a1.overlayScale.Scale = math.clamp(v1, 0.45, 1)
        end
    end
end

function v1.Update(a1, a2, a3, a4) -- Line: 573; upvalues: u20 (val), u45 (val), u40 (val)
    local navSpeed = a2.navSpeed
    a1.modeVal.Text = string.upper(a2.activeModeName)
    a1.speedVal.Text = string.format("%.2f", navSpeed)
    a1.speedVal.TextColor3 = navSpeed > 5 and Color3.fromRGB(255, 100, 50)
        or navSpeed > 1 and u20 or Color3.fromRGB(220, 220, 228)
    a1.fovVal.Text = (math.round(a2.cameraFov)) .. "deg"
    local v1 = math.deg(a2.cameraRoll)
    a1.rollVal.Text = string.format("%.1fdeg", v1)
    a1.rollVal.TextColor3 = 0.5 < (math.abs(v1)) and u20 or Color3.fromRGB(90, 90, 102)
    a1.spaceVal.Text = if not a2.useLocalPanning then "WORLD" else "LOCAL"
    a1.spaceVal.TextColor3 = a2.useLocalPanning and u20 or Color3.fromRGB(100, 200, 255)
    local v2 = if not a3 then "OFF" else "ON"
    a1.shakeVal.Text = v2
    local shakeVal_2 = a1.shakeVal
    v2 = a3 and Color3.fromRGB(220, 220, 228) or Color3.fromRGB(90, 90, 102)
    shakeVal_2.TextColor3 = v2
    a1.orbitVal.Text = if not a2.turntableMode then "-" else "ON"
    a1.orbitVal.TextColor3 = a2.turntableMode and u20 or Color3.fromRGB(90, 90, 102)

    if a1.heightBox and not a1.heightBox:IsFocused() then
        a1.heightBox.Text = string.format("%.2fm", (a2.minHeight or 0) / 3.57)
        a1.heightBox.TextColor3 = a2.minHeightEnabled and u20 or Color3.fromRGB(90, 90, 102)
        a1.heightBoxBg.BackgroundColor3 = a2.minHeightEnabled and u45 or u40
    end

    if a1.zoomBox and not a1.zoomBox:IsFocused() then
        a1.zoomBox.Text = string.format("%.2f", a2.fovStiffness)
    end

    if a1.panBox and not a1.panBox:IsFocused() then
        a1.panBox.Text = string.format("%.2f", a2.panStiffness)
    end

    if a1.shakeIntBox and not a1.shakeIntBox:IsFocused() then
        a1.shakeIntBox.Text = string.format("%.2f", a2.shakeIntensity)
    end

    if a1.swayIntBox and not a1.swayIntBox:IsFocused() then
        a1.swayIntBox.Text = string.format("%.2f", a2.swayIntensity)
    end

    a4:UpdateButtons()
end

return v1