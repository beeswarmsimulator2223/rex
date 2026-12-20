-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Carat.Carat
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: table
    local chatSettings = a1.chatSettings
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/InGameChat/Caret.png",
        LayoutOrder = a1.layoutOrder,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, -1),
        Size = UDim2.fromOffset(12, 8),
        ImageColor3 = chatSettings.BackgroundColor3,
        ImageTransparency = chatSettings.BackgroundTransparency,
    }
    local v2 = {}
    local UIGradient = chatSettings.UIGradient
        and React.createElement("UIGradient", chatSettings.UIGradient)
    v2.CaratGradient = UIGradient

    return createElement("ImageLabel", v1, v2)
end