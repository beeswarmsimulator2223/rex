-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ChipGroup.useChipGroupVariants
-- Decompile time: 2.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ChipSize = require(Foundation.Enums.ChipSize)
local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 24; upvalues: ChipSize (val), ChipGroupVariant (val)
    local v1 = {}
    v1[ChipSize.Small] = a1.Padding.XSmall
    v1[ChipSize.Medium] = a1.Padding.Small

    return {
        gap = v1,
        variants = {
            [ChipGroupVariant.Row] = {isWrapped = false},
            [ChipGroupVariant.Wrap] = {isWrapped = true},
        },
    }
end

return function(a1, a2, a3) -- Line: 45; upvalues: VariantsContext (val), variantsFactory (val)
    local v1 = VariantsContext.useVariants("ChipGroup", variantsFactory, a1)
    return {isWrapped = v1.variants[a2].isWrapped, gap = v1.gap[a3]}
end