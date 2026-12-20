-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IdentityIndicator.useIdentityIndicatorVariants
-- Decompile time: 2.15 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local IdentityIndicatorSize = require(Foundation.Enums.IdentityIndicatorSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 31; upvalues: IdentityIndicatorSize (val), IconSize (val)
    local v1 = {
        container = {tag = "row align-y-center auto-xy"},
        icon = {style = a1.Color.Content.Emphasis},
    }
    local v2 = {}
    v2[IdentityIndicatorSize.Small] = {
        container = {padding = {left = UDim.new(0, a1.Stroke.Standard)}},
        icon = {size = IconSize.XSmall},
    }
    v2[IdentityIndicatorSize.Medium] = {
        container = {padding = {left = UDim.new(0, a1.Stroke.Standard)}},
        icon = {size = IconSize.Small},
    }
    v2[IdentityIndicatorSize.Large] = {
        container = {padding = {left = UDim.new(0, a1.Size.Size_50)}},
        icon = {size = IconSize.Medium},
    }
    v2[IdentityIndicatorSize.XLarge] = {
        container = {padding = {left = UDim.new(0, a1.Size.Size_50)}},
        icon = {size = IconSize.Large},
    }
    v2[IdentityIndicatorSize.XXLarge] = {
        container = {padding = {left = UDim.new(0, a1.Size.Size_50)}},
        icon = {size = IconSize.XLarge},
    }

    return {common = v1, sizes = v2}
end

return function(a1, a2) -- Line: 66; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("IdentityIndicator", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end