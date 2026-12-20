-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.LineItemLayout
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens

return function(a1) -- Line: 12; upvalues: useDesignTokens (val), React (val); types: a1: table
    local u2 = useDesignTokens()
    local v1, u10 = React.useBinding(Vector2.new(0, 0))
    local createElement = React.createElement
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }
    local v3 = {
        Start = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0),
                Size = v1:map(function(a1) -- Line: 27; upvalues: u2 (val); types: a1: userdata
                    return UDim2.new(1, -(a1.X + u2.Size.Size_400), 1, 0)
                end),
            },
            a1.startSlot
        ),
    }
    local createElement_3 = React.createElement
    local v4 = {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.X,
    }

    v4[React.Change.AbsoluteSize] = function(a1) -- Line: 38; upvalues: u10 (val)
        u10(a1.AbsoluteSize)
    end

    v3.End = createElement_3("Frame", v4, a1.endSlot)

    return createElement("Frame", v2, v3)
end