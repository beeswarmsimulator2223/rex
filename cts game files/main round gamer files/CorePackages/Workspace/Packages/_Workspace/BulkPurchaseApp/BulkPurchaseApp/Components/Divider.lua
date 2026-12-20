-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Divider
-- Decompile time: 0.70 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens

return function(a1) -- Line: 10; upvalues: useDesignTokens (val), React (val); types: a1: table
    local v1 = useDesignTokens()
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = v1.Color.Stroke.Emphasis.Color3,
            BackgroundTransparency = v1.Color.Stroke.Emphasis.Transparency,
            LayoutOrder = a1.LayoutOrder,
            [React.Tag] = "data-testid=BulkPurchaseApp_Divider",
        }
    )
end