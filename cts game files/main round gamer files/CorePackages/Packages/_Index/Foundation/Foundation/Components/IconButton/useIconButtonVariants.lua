-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IconButton.useIconButtonVariants
-- Decompile time: 2.38 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.ButtonVariant)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local getSharedVariants = require(Foundation.Components.Button.getSharedVariants)

local function u40(a1) -- Line: 41; upvalues: getSharedVariants (val), InputSize (val)
    local v1 = getSharedVariants(a1)
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {
            radius = v1.sizes[InputSize.XSmall].container.radius,
            size = UDim2.fromOffset(v1.sizes[InputSize.XSmall].container.height, v1.sizes[InputSize.XSmall].container.height),
            padding = UDim.new(0, a1.Size.Size_150),
        },
    }
    v2[InputSize.Small] = {
        container = {
            radius = v1.sizes[InputSize.Small].container.radius,
            size = UDim2.fromOffset(v1.sizes[InputSize.Small].container.height, v1.sizes[InputSize.Small].container.height),
            padding = UDim.new(0, a1.Size.Size_200),
        },
    }
    v2[InputSize.Medium] = {
        container = {
            radius = v1.sizes[InputSize.Medium].container.radius,
            size = UDim2.fromOffset(v1.sizes[InputSize.Medium].container.height, v1.sizes[InputSize.Medium].container.height),
            padding = UDim.new(0, a1.Size.Size_250),
        },
    }
    v2[InputSize.Large] = {
        container = {
            radius = v1.sizes[InputSize.Large].container.radius,
            size = UDim2.fromOffset(v1.sizes[InputSize.Large].container.height, v1.sizes[InputSize.Large].container.height),
            padding = UDim.new(0, a1.Size.Size_300),
        },
    }

    return {common = {}, sizes = v2, types = v1.types}
end

return function(a1, a2, a3, a4)
    -- Line: 92
    -- upvalues: VariantsContext (val), u40 (val), composeStyleVariant (val), ColorNamespace (val)
    local v1 = VariantsContext.useVariants("IconButton", u40, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.types[a3][a4 or ColorNamespace.Color])
end