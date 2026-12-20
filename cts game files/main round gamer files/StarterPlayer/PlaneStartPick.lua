-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.PlaneStartPick
-- Decompile time: 11.97 ms

local Attribute, v1, v2, v3, v4, v5
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u15 = Players.LocalPlayer:WaitForChild("PlayerGui")
local PlaneStart = ReplicatedStorage:WaitForChild("PlaneStart", 60)

if not PlaneStart then
    return
end

local u24 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u30 = Color3.new(1, 1, 1)
local u35 = Color3.new(0, 0, 0)
local u36 = {{"air", "AIR"}, {"ground", "GROUND"}}
local u79 = nil
local u44 = {}
local u45 = (-1 / 0)

local function isPlaneName(a1) -- Line: 22; upvalues: u45 (ref), u44 (val), ReplicatedStorage (val)
    if 5 < os.clock() - u45 then
        u45 = os.clock()
        table.clear(u44)

        local Hulls = ReplicatedStorage:FindFirstChild("Hulls")

        if Hulls then
            local Attribute

            for i, v in ipairs(Hulls:GetChildren()) do
                if v:GetAttribute("plane") then
                    u44[v.Name] = true
                    Attribute = v:GetAttribute("DisplayName")

                    if type(Attribute) == "string" and Attribute ~= "" then
                        u44[Attribute] = true
                    end
                end
            end
        end
    end

    return u44[a1] == true
end

local function slotBox() -- Line: 41; upvalues: u15 (val)
    local spawn = u15:FindFirstChild("spawn")
    local sel = spawn and spawn:FindFirstChild("sel")
    local v1 = sel and sel:FindFirstChild("slot5")
    local opened = v1 and v1:FindFirstChild("opened")
    v1 = opened and opened:FindFirstChild("hull")

    if opened and v1 then
        return opened, (v1.Text:gsub("<[^>]*>", ""))
    end

    return nil
end

local function paint(a1) -- Line: 51; upvalues: u79 (ref), u30 (val), u35 (val)
    local v1, v2

    for k, v in pairs(a1) do
        v2 = u79 == k and u30 or u35
        v.BackgroundColor3 = v2
        v.BackgroundTransparency = if not v1 then 0.45 else 0
        v.TextColor3 = v1 and u35 or u30
    end
end

local function build(a1)
    -- Line: 60
    -- upvalues: u36 (val), u24 (val), u30 (val), u79 (ref), PlaneStart (val), paint (val)
    local TextButton, UIPadding, UIStroke, UITextSizeConstraint, v1, v2
    local Frame = Instance.new("Frame")
    Frame.Name = "PlaneStart"
    Frame.AnchorPoint = Vector2.new(1, 1)
    Frame.Position = UDim2.new(0.95, 0, 0.755, 0)
    Frame.Size = UDim2.new(0.45, 0, 0.13, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = a1.ZIndex + 3
    Frame.Visible = false
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    UIListLayout.Padding = UDim.new(0, 6)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame
    local u35 = {}

    for i, v in ipairs(u36) do
        TextButton = Instance.new("TextButton")
        TextButton.Name = v[1]
        TextButton.LayoutOrder = i
        TextButton.Size = UDim2.new(0.5, -3, 1, 0)
        TextButton.BorderSizePixel = 0
        TextButton.FontFace = u24
        TextButton.Text = v[2]
        TextButton.TextScaled = true
        TextButton.ZIndex = Frame.ZIndex
        UITextSizeConstraint = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint.MaxTextSize = 16
        UITextSizeConstraint.Parent = TextButton
        UIPadding = Instance.new("UIPadding")
        v1 = UDim.new(0.22, 0)
        v2 = UDim.new(0.22, 0)
        UIPadding.PaddingTop = v1
        UIPadding.PaddingBottom = v2
        UIPadding.Parent = TextButton
        UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Color = u30
        UIStroke.Thickness = 1
        UIStroke.Transparency = 0.4
        UIStroke.Parent = TextButton

        TextButton.MouseButton1Click:Connect(function()
            -- Line: 100
            -- upvalues: u79 (upval), v (val), PlaneStart (upval), paint (upval), u35 (val)
            PlaneStart:FireServer(v[1])
            paint(u35)
        end)

        TextButton.Parent = Frame
        u35[v[1]] = TextButton
    end

    Frame.Parent = a1

    return Frame, u35
end

local function airOnly() -- Line: 114
    local Attribute = workspace:GetAttribute("event_flags")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = string.find("," .. Attribute .. ",", ",airstart,", 1, true) ~= nil
    end

    return v1
end

local v6 = nil
local v7 = nil

while true do
    v1, v2 = slotBox()

    if v1 then
        if not v6 or v6.Parent ~= v1 then
            v3, v4 = build(v1)
            v6 = v3
            v7 = v4
        end

        v3 = isPlaneName(v2)

        if v3 and u79 == nil then
            u79 = "air"
            PlaneStart:FireServer(u79)
        end

        v4 = v3

        if v4 then
            Attribute = workspace:GetAttribute("event_flags")
            v5 = false

            if type(Attribute) == "string" then
                v5 = string.find("," .. Attribute .. ",", ",airstart,", 1, true) ~= nil
            end

            v4 = not v5
        end

        v6.Visible = v4

        if v3 then
            paint(v7)
        end
    end

    task.wait(0.5)
end