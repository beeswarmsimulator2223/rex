-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.callouts
-- Decompile time: 17.47 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local uitheme = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("uitheme"))
local hudscale = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("hudscale"))
local v1 = {}
local u31 = {}
local v2 = {
    name = "flapover",
    size = 28,
    blink = true,
    any = true,
    colour = uitheme.danger.text,
    read = function(a1) -- Line: 34
        if a1.flapover then
            return "FLAP OVERSPEED"
        end

        return nil
    end,
}
local v3 = {
    name = "ice",
    size = 24,
    any = true,
    colour = uitheme.danger.text,
    read = function(a1) -- Line: 43
        if 2 <= (a1.icelevel or 0) then
            return "SEVERE ICING"
        end

        return nil
    end,
}
local v4 = {
    name = "icelight",
    size = 20,
    any = true,
    colour = uitheme.quests.text,
    read = function(a1) -- Line: 54
        if (a1.icelevel or 0) == 1 then
            return "ICING"
        end

        return nil
    end,
}
local v5 = {
    name = "dump",
    size = 20,
    any = true,
    colour = uitheme.quests.text,
    read = function(a1) -- Line: 63
        if a1.dump == true then
            return "FUEL DUMP"
        end

        return nil
    end,
}
local v6 = {
    name = "vrs",
    size = 30,
    blink = true,
    colour = uitheme.danger.text,
    read = function(a1) -- Line: 72
        if a1.vrs then
            return "VORTEX RING STATE"
        end

        return nil
    end,
}
local v7 = {
    name = "autorot",
    size = 24,
    colour = uitheme.quests.text,
    read = function(a1) -- Line: 80
        if a1.autorotating then
            return "AUTOROTATION"
        end

        return nil
    end,
}
local v8 = {
    name = "hover",
    size = 20,
    colour = uitheme.success.text,
    read = function(a1) -- Line: 88
        return a1.autothrottle and a1.modename or nil
    end,
}
u31[1] = v2
u31[2] = v3
u31[3] = v4
u31[4] = v5
u31[5] = v6
u31[6] = v7
u31[7] = v8
local u60 = nil
local u61 = nil

local function build()
    -- Line: 97
    -- upvalues: Players (val), u61 (ref), u31 (val), uitheme (val), u60 (ref), hudscale (val)
    local UIStroke, v1
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "callouts"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 20
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local Frame = Instance.new("Frame")
    Frame.Name = "stack"
    Frame.AnchorPoint = Vector2.new(0.5, 0)
    Frame.Position = UDim2.fromScale(0.5, 0.11)
    Frame.Size = UDim2.fromScale(0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.XY
    Frame.BackgroundTransparency = 1
    Frame.Parent = ScreenGui
    Instance.new("UIScale").Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 4)
    UIListLayout.Parent = Frame
    u61 = {}

    for i, v in ipairs(u31) do
        v1 = Instance.new("TextLabel")
        v1.Name = v.name
        v1.LayoutOrder = i
        v1.AutomaticSize = Enum.AutomaticSize.XY
        v1.Size = UDim2.fromOffset(0, 0)
        v1.BackgroundTransparency = 1
        v1.Font = Enum.Font.GothamBold
        v1.TextSize = v.size
        v1.TextColor3 = v.colour
        v1.Text = ""
        v1.Visible = false
        UIStroke = Instance.new("UIStroke")
        UIStroke.Color = uitheme.outline(v.colour)
        UIStroke.Thickness = 2
        UIStroke.Transparency = 0.35
        UIStroke.Parent = v1
        v1.Parent = Frame
        u61[i] = {shown = 0, spec = v, label = v1, stroke = UIStroke}
    end

    ScreenGui.Parent = PlayerGui
    u60 = ScreenGui

    hudscale.bind("flight", Frame)
end

function v1.draw(a1, a2) -- Line: 165; upvalues: u60 (ref), build (val), u61 (ref)
    local v1, v2, v3, v4
    debug.profilebegin("callouts.draw")

    if not u60 or not u60.Parent then
        build()
    end

    local v5 = false

    if a1 ~= nil then
        v5 = a1.kind == "heli"
    end

    local v6 = 1 - math.exp(-a2 / 0.12)

    for i, v in ipairs(u61) do
        v4 = if a1 == nil then
            nil
        else
            if v5 then
                v.spec.read(a1) or nil
            else
                v.spec.any and v.spec.read(a1) or nil
        v3 = if not v4 then 0 else 1
        v.shown = v.shown + (v3 - v.shown) * v6

        if v4 and v.label.Text ~= v4 then
            v.label.Text = v4
        end

        v1 = 0.01 < v.shown
        v.label.Visible = v1

        if v1 then
            v2 = 1 - v.shown

            if v.spec.blink and v4 and math.floor((os.clock()) / 0.25) % 2 == 1 then
                v2 = 1
            end

            v.label.TextTransparency = v2
            v.stroke.Transparency = 0.35 + 0.65 * v2
        end
    end

    debug.profileend()
end

return v1