-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.Frame
-- Decompile time: 1.33 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local React = require(GenericAbuseReporting.Parent.React)

return (React.forwardRef(function(a1, a2) -- Line: 15; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {BorderSizePixel = 0}
    local AutomaticSize = a1.AutomaticSize or Enum.AutomaticSize.XY
    v1.AutomaticSize = AutomaticSize
    v1.BackgroundColor3 = a1.BackgroundColor3
    v1.BackgroundTransparency = a1.BackgroundTransparency or 1
    v1.LayoutOrder = a1.LayoutOrder
    v1.Position = a1.Position
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v1.Size = Size
    v1.ZIndex = a1.ZIndex
    v1.children = a1.children
    v1.ref = a2

    return createElement("Frame", v1)
end))