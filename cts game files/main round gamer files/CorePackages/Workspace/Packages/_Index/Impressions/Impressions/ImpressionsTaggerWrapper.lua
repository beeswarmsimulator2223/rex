-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsTaggerWrapper
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("Impressions")).Parent
local React = require(Parent.React)
local useImpressionsTagger = require(script.Parent.useImpressionsTagger)

return function(a1) -- Line: 14; upvalues: React (val), useImpressionsTagger (val); types: a1: table
    local v1 = React.useRef(nil)
    useImpressionsTagger(v1, a1.impressionsTag, a1.impressionsIndex)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = a1.impressionsIndex,
            ref = v1,
        },
        {ComponentWithImpressionsTag = a1.renderComponent()}
    )
end