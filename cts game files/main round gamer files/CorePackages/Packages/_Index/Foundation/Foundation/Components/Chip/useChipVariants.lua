-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Chip.useChipVariants
-- Decompile time: 2.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ChipSize = require(Foundation.Enums.ChipSize)
local ChipVariant = require(Foundation.Enums.ChipVariant)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 17; upvalues: ChipSize (val), ChipVariant (val)
    local v1 = {}
    v1[ChipSize.Small] = (UDim.new(0, a1.Padding.Small))
    v1[ChipSize.Medium] = (UDim.new(0, a1.Padding.Medium))
    v1[ChipSize.Large] = (UDim.new(0, a1.Padding.Large))
    local v2 = {
        [ChipSize.Small] = {chip = {tag = "size-0-600"}, text = {tag = "text-label-small"}},
        [ChipSize.Medium] = {chip = {tag = "size-0-800"}, text = {tag = "text-label-medium"}},
        [ChipSize.Large] = {chip = {tag = "size-0-1000"}, text = {tag = "text-label-medium"}},
    }
    local v3 = {}
    local Utility = ChipVariant.Utility
    local v4 = {}
    v4[true] = {
        chip = {backgroundStyle = a1.Inverse.Surface.Surface_0},
        text = {contentStyle = a1.Inverse.Content.Emphasis},
    }
    v4[false] = {
        chip = {backgroundStyle = a1.Color.ActionUtility.Background},
        text = {contentStyle = a1.Color.ActionUtility.Foreground},
    }
    v3[Utility] = v4
    local Standard = ChipVariant.Standard
    v4 = {}
    v4[true] = {
        chip = {backgroundStyle = a1.Inverse.Surface.Surface_0},
        text = {contentStyle = a1.Inverse.Content.Emphasis},
    }
    v4[false] = {
        chip = {backgroundStyle = a1.Color.ActionStandard.Background},
        text = {contentStyle = a1.Color.ActionStandard.Foreground},
    }
    v3[Standard] = v4

    return {
        common = {
            chip = {tag = "row align-x-center align-y-center auto-x radius-circle clip"},
            text = {tag = "shrink size-0-full auto-x text-truncate-end"},
        },
        sizes = v2,
        types = v3,
        textSpacing = v1,
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 75
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a4: boolean, a5: boolean, a6: boolean
    local v1 = VariantsContext.useVariants("Chip", variantsFactory, a1)
    return composeStyleVariant(
        v1.common,
        v1.sizes[a2],
        v1.types[a3][a4],
        {
            text = {
                padding = {
                    left = if not a5 then v1.textSpacing[a2] else nil,
                    right = if not a6 then v1.textSpacing[a2] else nil,
                },
            },
        }
    )
end