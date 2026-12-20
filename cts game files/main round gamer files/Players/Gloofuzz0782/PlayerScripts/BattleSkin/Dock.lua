-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.BattleSkin.Dock
-- Decompile time: 2.68 ms

local Skin = require(script.Parent.Skin)
local u5 = {EDGE = 7}

local function layout(a1) -- Line: 7
    return a1 and a1:FindFirstChildOfClass("UIListLayout")
end

function u5.compact(a1) -- Line: 11
    local UIListLayout = a1 and a1:FindFirstChildOfClass("UIListLayout")
    local v1 = false

    if UIListLayout ~= nil then
        v1 = UIListLayout.Wraps == true
    end

    return v1
end

function u5.column(a1) -- Line: 16
    local UIListLayout = a1 and a1:FindFirstChildOfClass("UIListLayout")
    local v1 = false

    if UIListLayout ~= nil then
        v1 = false

        if UIListLayout.Wraps == true then
            v1 = UIListLayout.FillDirection == Enum.FillDirection.Horizontal
        end
    end

    return v1
end

function u5.span(a1) -- Line: 21; upvalues: u5 (val)
    if u5.column(a1) then
        return 1
    end

    return 0.5
end

function u5.gap(a1) -- Line: 25
    local UIListLayout = a1 and a1:FindFirstChildOfClass("UIListLayout")
    return UIListLayout and UIListLayout.Padding.Offset or 0
end

function u5.lift(a1) -- Line: 30
    local Attribute = a1 and a1:GetAttribute("lift")
    return not (type(Attribute) ~= "number") and Attribute or 0
end

function u5.slotsBottom(a1) -- Line: 35
    local Y = a1.AbsolutePosition.Y

    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") and j.Visible and j.Name:match("^slot%d$") then
            Y = math.max(Y, j.AbsolutePosition.Y + j.AbsoluteSize.Y)
        end
    end

    return Y
end

function u5.top(a1, a2) -- Line: 45; upvalues: u5 (val), Skin (val)
    local Y = a1.AbsolutePosition.Y
    local v1 = false

    for i, j in a1:GetChildren() do
        if j ~= a2
            and j:IsA("GuiObject")
            and j.Visible
            and j.LayoutOrder < a2.LayoutOrder then
            Y = math.max(Y, j.AbsolutePosition.Y + j.AbsoluteSize.Y)
            v1 = true
        end
    end

    return v1 and Y + (u5.gap(a1)) * Skin.scaleOf(a1) or Y
end

return u5