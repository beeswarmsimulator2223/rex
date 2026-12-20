-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.useOptionSelectorGroupVariants
-- Decompile time: 1.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputLabelSize = require(Foundation.Enums.InputLabelSize)
local OptionSelectorGroupSize = require(Foundation.Enums.OptionSelectorGroupSize)
local Orientation = require(Foundation.Enums.Orientation)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1)
    -- Line: 29
    -- upvalues: OptionSelectorGroupSize (val), InputLabelSize (val), Orientation (val)
    local v1 = {}
    v1[OptionSelectorGroupSize.XSmall] = {legend = {size = InputLabelSize.Small}}
    v1[OptionSelectorGroupSize.Small] = {legend = {size = InputLabelSize.Small}}
    v1[OptionSelectorGroupSize.Medium] = {legend = {size = InputLabelSize.Medium}}

    return {
        common = {
            container = {tag = "col gap-small size-full-0 auto-y"},
            list = {tag = "gap-medium size-full-0 auto-y"},
        },
        sizes = v1,
        orientations = {
            [Orientation.Vertical] = {list = {tag = {col = true}}},
            [Orientation.Horizontal] = {list = {tag = {row = true}}},
        },
    }
end

return function(a1, a2, a3)
    -- Line: 75
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("OptionSelectorGroup", variantsFactory, a1)
    return (composeStyleVariant(v1.common, v1.sizes[a2], v1.orientations[a3]))
end