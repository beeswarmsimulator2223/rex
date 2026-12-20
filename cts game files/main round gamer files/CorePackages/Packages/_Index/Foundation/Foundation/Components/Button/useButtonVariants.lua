-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.useButtonVariants
-- Decompile time: 1.99 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.ButtonVariant)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local getSharedVariants = require(script.Parent.getSharedVariants)

require(Foundation.Providers.Style.Tokens)

local function u40(a1) -- Line: 47; upvalues: getSharedVariants (val), InputSize (val)
    local v1 = getSharedVariants(a1)
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {
            tag = "gap-xsmall padding-small",
            radius = v1.sizes[InputSize.XSmall].container.radius,
            height = v1.sizes[InputSize.XSmall].container.height,
        },
        icon = {size = UDim2.fromOffset(a1.Size.Size_300, a1.Size.Size_300)},
        text = {tag = "text-label-small"},
    }
    v2[InputSize.Small] = {
        container = {
            tag = "gap-xsmall padding-small",
            radius = v1.sizes[InputSize.Small].container.radius,
            height = v1.sizes[InputSize.Small].container.height,
        },
        icon = {size = UDim2.fromOffset(a1.Size.Size_400, a1.Size.Size_400)},
        text = {tag = "text-label-small"},
    }
    v2[InputSize.Medium] = {
        container = {
            tag = "gap-small padding-medium",
            radius = v1.sizes[InputSize.Medium].container.radius,
            height = v1.sizes[InputSize.Medium].container.height,
        },
        icon = {size = UDim2.fromOffset(a1.Size.Size_500, a1.Size.Size_500)},
        text = {tag = "text-label-medium"},
    }
    v2[InputSize.Large] = {
        container = {
            tag = "gap-small padding-medium",
            radius = v1.sizes[InputSize.Large].container.radius,
            height = v1.sizes[InputSize.Large].container.height,
        },
        icon = {size = UDim2.fromOffset(a1.Size.Size_600, a1.Size.Size_600)},
        text = {tag = "text-label-large"},
    }

    return {
        common = {
            container = {tag = "row align-x-center align-y-center clip"},
            text = {tag = "shrink size-0-full auto-x text-truncate-end"},
        },
        sizes = v2,
        types = v1.types,
    }
end

return function(a1, a2, a3, a4)
    -- Line: 117
    -- upvalues: VariantsContext (val), u40 (val), composeStyleVariant (val), ColorNamespace (val)
    local v1 = VariantsContext.useVariants("Button", u40, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.types[a3][a4 or ColorNamespace.Color])
end