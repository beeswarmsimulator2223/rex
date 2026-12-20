-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Breadcrumb.useBreadcrumbVariants
-- Decompile time: 2.82 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

require(Foundation.Providers.Style.Tokens)

local function variantsFactory(a1) -- Line: 39; upvalues: InputSize (val), IconSize (val), AvatarIconSize (val)
    local v1 = {
        container = {tag = "row align-y-center auto-xy padding-y-xsmall"},
        item = {tag = "row align-y-center gap-small auto-x"},
        itemText = {tag = "row align-y-center gap-xsmall auto-xy"},
        separator = {tag = "row align-x-center align-y-center size-600-0 auto-y"},
        current = {tag = "content-emphasis"},
        label = {tag = "content-emphasis"},
        accessory = {style = a1.Color.Content.Emphasis},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        separator = {textTag = "auto-xy text-body-small content-default"},
        current = {tag = "auto-xy text-title-small"},
        label = {tag = "auto-xy text-body-small"},
        accessory = {
            tag = "size-400-400 radius-small",
            iconSize = IconSize.XSmall,
            avatarSize = AvatarIconSize.Small,
        },
        item = {tag = "size-0-600"},
        overflow = {size = InputSize.XSmall},
    }
    v2[InputSize.Small] = {
        separator = {textTag = "auto-xy text-body-small content-default"},
        current = {tag = "auto-xy text-title-small"},
        label = {tag = "auto-xy text-body-small"},
        accessory = {
            tag = "size-400-400 radius-small",
            iconSize = IconSize.XSmall,
            avatarSize = AvatarIconSize.Small,
        },
        item = {tag = "size-0-600"},
        overflow = {size = InputSize.XSmall},
    }
    v2[InputSize.Medium] = {
        separator = {textTag = "auto-xy text-body-medium content-default"},
        current = {tag = "auto-xy text-title-medium"},
        label = {tag = "auto-xy text-body-medium"},
        accessory = {
            tag = "size-500-500 radius-small",
            iconSize = IconSize.Small,
            avatarSize = AvatarIconSize.Medium,
        },
        item = {tag = "size-0-600"},
        overflow = {size = InputSize.XSmall},
    }
    v2[InputSize.Large] = {
        separator = {textTag = "auto-xy text-body-large content-default"},
        current = {tag = "auto-xy text-title-large"},
        label = {tag = "auto-xy text-body-large"},
        accessory = {
            tag = "size-600-600 radius-medium",
            iconSize = IconSize.Medium,
            avatarSize = AvatarIconSize.Large,
        },
        item = {tag = "size-0-800"},
        overflow = {size = InputSize.Small},
    }

    return {common = v1, sizes = v2}
end

return function(a1, a2)
    -- Line: 112
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Breadcrumb", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end