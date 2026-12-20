-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.withCommonProps
-- Decompile time: 0.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

return function(a1, a2) -- Line: 6
    if type(a2) == "table" then
        a2.AnchorPoint = a1.AnchorPoint
        a2.LayoutOrder = a1.LayoutOrder
        a2.Position = a1.Position
        a2.Visible = a1.Visible
        a2.ZIndex = a1.ZIndex
        a2.onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged
        a2.onAbsolutePositionChanged = a1.onAbsolutePositionChanged
        a2.testId = a1.testId
    end

    return a2
end