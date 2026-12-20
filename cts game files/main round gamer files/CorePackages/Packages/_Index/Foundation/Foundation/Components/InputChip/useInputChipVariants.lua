-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputChip.useInputChipVariants
-- Decompile time: 1.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 37; upvalues: InputSize (val)
    local v1 = {
        container = {tag = "row align-x-center align-y-center auto-x radius-small bg-action-standard clip"},
        text = {
            tag = "shrink size-0-full auto-x text-truncate-end",
            contentStyle = a1.Color.ActionStandard.Foreground,
        },
        close = {tag = "auto-xy"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {tag = "size-0-400"},
        text = {
            tag = "text-caption-small",
            padding = {
                left = UDim.new(0, a1.Size.Size_150),
                right = UDim.new(0, a1.Padding.XSmall),
            },
        },
        close = {padding = {right = UDim.new(0, a1.Size.Size_150)}},
    }
    v2[InputSize.Small] = {
        container = {tag = "size-0-500"},
        text = {
            tag = "text-label-small",
            padding = {
                left = UDim.new(0, a1.Padding.Small),
                right = UDim.new(0, a1.Size.Size_150),
            },
        },
        close = {padding = {right = UDim.new(0, a1.Padding.Small)}},
    }
    v2[InputSize.Medium] = {
        container = {tag = "size-0-600"},
        text = {
            tag = "text-label-small",
            padding = {
                left = UDim.new(0, a1.Padding.Small),
                right = UDim.new(0, a1.Size.Size_150),
            },
        },
        close = {padding = {right = UDim.new(0, a1.Padding.Small)}},
    }
    v2[InputSize.Large] = {
        container = {tag = "size-0-800"},
        text = {
            tag = "text-label-medium",
            padding = {
                left = UDim.new(0, a1.Padding.Medium),
                right = UDim.new(0, a1.Padding.Small),
            },
        },
        close = {padding = {right = UDim.new(0, a1.Padding.Medium)}},
    }

    return {common = v1, sizes = v2}
end

return function(a1, a2)
    -- Line: 117
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("InputChip", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end