-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DataSlider.useDataSliderAccessoryVariants
-- Decompile time: 1.06 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 21; upvalues: DataSliderAccessoryPlacement (val)
    local v1 = {container = {tag = "fill auto-y"}, text = {tag = "size-full-0 auto-y text-truncate-end"}}
    return {
        common = {container = {tag = "row align-y-center"}, text = {tag = "text-label-medium content-default"}},
        placements = {
            [DataSliderAccessoryPlacement.Bottom] = v1,
            [DataSliderAccessoryPlacement.Top] = v1,
            [DataSliderAccessoryPlacement.Sides] = {container = {tag = "auto-xy"}, text = {tag = "auto-xy"}},
        },
        trackEnds = {
            Leading = {container = {tag = "align-x-left"}, text = {tag = "text-align-x-left"}},
            Trailing = {container = {tag = "align-x-right"}, text = {tag = "text-align-x-right"}},
        },
    }
end

return function(a1, a2, a3)
    -- Line: 56
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: string
    local v1 = VariantsContext.useVariants("DataSliderAccessory", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.placements[a2], v1.trackEnds[a3])
end