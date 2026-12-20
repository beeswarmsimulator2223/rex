-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.UIListLayout
-- Decompile time: 0.54 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local React = require(GenericAbuseReporting.Parent.React)

return function(a1) -- Line: 12; upvalues: React (val); types: a1: table
    return React.createElement(
        "UIListLayout",
        {
            FillDirection = a1.FillDirection,
            HorizontalAlignment = a1.HorizontalAlignment,
            Padding = a1.Padding,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = a1.VerticalAlignment,
            ref = a1.Ref,
        }
    )
end