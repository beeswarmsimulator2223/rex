-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Checkbox.useCheckboxVariants
-- Decompile time: 2.30 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)
require(Foundation.Components.InternalInput)

local InputSize = require(Foundation.Enums.InputSize)
require(Foundation.Enums.ControlState)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 29; upvalues: InputSize (val)
    local v1 = {
        input = {
            tag = "radius-small",
            colors = {checkedStyle = a1.Color.ActionSubEmphasis.Background},
            cursorRadius = UDim.new(0, a1.Radius.Small),
        },
        checkmark = {tag = "position-center-center anchor-center-center content-action-sub-emphasis"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        input = {size = UDim2.fromOffset(a1.Size.Size_400, a1.Size.Size_400)},
        checkmark = {tag = "size-400"},
    }
    v2[InputSize.Small] = {
        input = {size = UDim2.fromOffset(a1.Size.Size_500, a1.Size.Size_500)},
        checkmark = {tag = "size-500"},
    }
    v2[InputSize.Medium] = {
        input = {size = UDim2.fromOffset(a1.Size.Size_600, a1.Size.Size_600)},
        checkmark = {tag = "size-600"},
    }
    v2[InputSize.Large] = {
        input = {size = UDim2.fromOffset(a1.Size.Size_600, a1.Size.Size_600)},
        checkmark = {tag = "size-600"},
    }

    return {common = v1, sizes = v2}
end

return function(a1, a2) -- Line: 67; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Checkbox", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end