-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.OptionSelectorGroupContext
-- Decompile time: 0.91 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.FillBehavior)

return React.createContext({
    Selectable = true,
    testId = "",
    onValueChanged = function(a1) -- Line: 24; types: a1: string?
        warn("No OptionSelectorGroupProvider found for OptionSelectorGroup")
    end,
    orientation = (require(Foundation.Enums.Orientation)).Vertical,
    size = (require(Foundation.Enums.OptionSelectorGroupSize)).Medium,
})