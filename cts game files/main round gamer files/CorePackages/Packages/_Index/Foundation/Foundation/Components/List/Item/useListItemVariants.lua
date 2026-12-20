-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.Item.useListItemVariants
-- Decompile time: 2.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local useTextSizeOffset = require(Foundation.Providers.Style.useTextSizeOffset)

local function variantsFactory(a1) -- Line: 25; upvalues: InputSize (val), IconSize (val)
    local v1 = {}
    v1[InputSize.XSmall] = {
        title = {tag = "text-title-small"},
        metadata = {tag = "text-body-small"},
        description = {tag = "text-body-small"},
        icon = {size = IconSize.XSmall},
    }
    v1[InputSize.Small] = {
        title = {tag = "text-title-medium"},
        metadata = {tag = "text-body-small"},
        description = {tag = "text-body-small"},
        icon = {size = IconSize.Small},
    }
    v1[InputSize.Medium] = {
        title = {tag = "text-title-medium"},
        metadata = {tag = "text-body-medium"},
        description = {tag = "text-body-medium"},
        icon = {size = IconSize.Medium},
    }
    v1[InputSize.Large] = {
        title = {tag = "text-title-large"},
        metadata = {tag = "text-body-medium"},
        description = {tag = "text-body-medium"},
        icon = {size = IconSize.Large},
    }

    return {
        common = {
            title = {tag = "auto-xy text-wrap text-align-x-left content-emphasis"},
            metadata = {tag = "auto-xy text-align-x-left text-truncate-split"},
            description = {tag = "text-align-x-left"},
        },
        sizes = v1,
        descriptionClamp = {
            [true] = {description = {tag = "size-full-0 auto-y text-truncate-end"}},
            [false] = {description = {tag = "auto-xy text-wrap"}},
        },
    }
end

return function(a1, a2, a3)
    -- Line: 78
    -- upvalues: VariantsContext (val), variantsFactory (val), useTextSizeOffset (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("ListItem", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.descriptionClamp[a3 and (useTextSizeOffset()) <= 0])
end