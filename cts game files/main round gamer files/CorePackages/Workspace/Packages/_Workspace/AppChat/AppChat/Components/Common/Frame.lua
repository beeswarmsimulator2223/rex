-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Common.Frame
-- Decompile time: 3.13 ms

local AppChat = script:FindFirstAncestor("AppChat")
local React = require(AppChat.Parent.React)
local u9 = {}
local Center = Enum.HorizontalAlignment.Center
local v1 = {}
local Center_2 = Enum.VerticalAlignment.Center
v1[Center_2] = {anchor = Vector2.new(0.5, 0.5), position = UDim2.fromScale(0.5, 0.5)}
local Top = Enum.VerticalAlignment.Top
v1[Top] = {anchor = Vector2.new(0.5, 0), position = UDim2.fromScale(0.5, 0)}
local Bottom = Enum.VerticalAlignment.Bottom
v1[Bottom] = {anchor = Vector2.new(0.5, 1), position = UDim2.fromScale(0.5, 1)}
u9[Center] = v1
local Left = Enum.HorizontalAlignment.Left
v1 = {}
local Center_3 = Enum.VerticalAlignment.Center
v1[Center_3] = {anchor = Vector2.new(0, 0.5), position = UDim2.fromScale(0, 0.5)}
local Top_2 = Enum.VerticalAlignment.Top
v1[Top_2] = {anchor = Vector2.new(0, 0), position = UDim2.fromScale(0, 0)}
local Bottom_2 = Enum.VerticalAlignment.Bottom
v1[Bottom_2] = {anchor = Vector2.new(0, 1), position = UDim2.fromScale(0, 1)}
u9[Left] = v1
local Right = Enum.HorizontalAlignment.Right
v1 = {}
local Center_4 = Enum.VerticalAlignment.Center
v1[Center_4] = {anchor = Vector2.new(1, 0.5), position = UDim2.fromScale(1, 0.5)}
local Top_3 = Enum.VerticalAlignment.Top
v1[Top_3] = {anchor = Vector2.new(1, 0), position = UDim2.fromScale(1, 0)}
local Bottom_3 = Enum.VerticalAlignment.Bottom
v1[Bottom_3] = {anchor = Vector2.new(1, 1), position = UDim2.fromScale(1, 1)}
u9[Right] = v1

return function(a1) -- Line: 36; upvalues: React (val), u9 (val); types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.horizontalAlignment, a1.verticalAlignment}
    local v2, v3 = useMemo(
        function() -- Line: 37; upvalues: a1 (val), u9 (upval)
            if a1.horizontalAlignment and a1.verticalAlignment then
                return u9[a1.horizontalAlignment][a1.verticalAlignment].anchor,
                    u9[a1.horizontalAlignment][a1.verticalAlignment].position
            end

            return nil, nil
        end,
        v1
    )
    local createElement = React.createElement
    local v4 = {
        BorderSizePixel = 0,
        AnchorPoint = a1.AnchorPoint or v2,
        BackgroundColor3 = a1.BackgroundColor3,
        BackgroundTransparency = a1.BackgroundTransparency or 1,
        ClipsDescendants = a1.ClipsDescendants,
        LayoutOrder = a1.LayoutOrder,
        Position = a1.Position or v3,
    }
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v4.Size = Size
    v4.ZIndex = a1.ZIndex
    v4.children = a1.children

    return createElement("Frame", v4)
end