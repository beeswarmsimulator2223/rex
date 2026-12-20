-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Scrim
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = (require(Parent.Style)).useDesignTokens

return (React.forwardRef(function(a1, a2) -- Line: 10; upvalues: useDesignTokens (val), React (val); types: a1: table
    local v1 = useDesignTokens()
    return React.createElement(
        "Frame",
        {
            ClipsDescendants = false,
            Active = true,
            ref = a2,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = v1.Color.Common.Scrim.Transparency,
            BackgroundColor3 = v1.Color.Common.Scrim.Color3,
        },
        a1.children
    )
end))