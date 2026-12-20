-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Common.UIListLayout
-- Decompile time: 0.43 ms

local AppChat = script:FindFirstAncestor("AppChat")
local React = require(AppChat.Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: table
    return React.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = a1.HorizontalAlignment,
            FillDirection = a1.FillDirection,
            VerticalAlignment = a1.VerticalAlignment,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
end