-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NumberInput.useNumberInputVariants
-- Decompile time: 2.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.NumberInputControlsVariant)

local InputSize = require(Foundation.Enums.InputSize)
local IconSize = require(Foundation.Enums.IconSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 19; upvalues: InputSize (val), IconSize (val)
    local v1 = {}
    v1[InputSize.XSmall] = {
        controls = {
            tag = "radius-small",
            width = a1.Size.Size_1200,
            buttonSize = a1.Size.Size_600,
            iconSize = IconSize.XSmall,
            radius = a1.Radius.Small,
        },
    }
    v1[InputSize.Small] = {
        controls = {
            tag = "radius-medium",
            width = a1.Size.Size_1600,
            buttonSize = a1.Size.Size_800,
            iconSize = IconSize.Small,
            radius = a1.Radius.Medium,
        },
    }
    v1[InputSize.Medium] = {
        controls = {
            tag = "radius-medium",
            width = a1.Size.Size_2000,
            buttonSize = a1.Size.Size_1000,
            iconSize = IconSize.Medium,
            radius = a1.Radius.Medium,
        },
    }
    v1[InputSize.Large] = {
        controls = {
            tag = "radius-medium",
            width = a1.Size.Size_2400,
            buttonSize = a1.Size.Size_1200,
            iconSize = IconSize.Large,
            radius = a1.Radius.Medium,
        },
    }

    return {common = {controls = {tag = "row align-y-center bg-action-standard"}}, sizes = v1}
end

return function(a1, a2) -- Line: 67; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("NumberInput", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end