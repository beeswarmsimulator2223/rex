-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.useBaseMenuItemVariants
-- Decompile time: 3.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local IconSize = require(Foundation.Enums.IconSize)

local function variantsMap(a1) -- Line: 38; upvalues: InputSize (val), IconSize (val)
    local v1 = {
        container = {tag = ""},
        icon = {tag = "radius-small content-emphasis", style = a1.Color.Content.Emphasis},
        text = {tag = "fill auto-xy text-align-x-left text-truncate-end content-emphasis"},
        title = {tag = "fill auto-xy text-align-x-left text-truncate-end content-default"},
        check = {tag = "content-emphasis", style = a1.Color.Content.Emphasis},
        slotAlign = {tag = "align-x-center align-y-center"},
        submenuContent = {tag = "stroke-standard stroke-default radius-medium"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {
            tag = "size-full-600 radius-small",
            paddingLeftWithCheck = 0,
            paddingLeftWithoutCheck = a1.Padding.Small,
            paddingRight = a1.Padding.Small,
        },
        wrapper = {gap = a1.Size.Size_150},
        icon = {tag = "size-400", size = IconSize.XSmall},
        text = {tag = "text-body-small"},
        title = {tag = "text-caption-small", checkColumnWidth = a1.Size.Size_500},
        check = {tag = "size-500-400", size = a1.Size.Size_400},
        chevron = {size = IconSize.Small},
        groupPadding = {size = a1.Padding.XSmall},
    }
    v2[InputSize.Small] = {
        container = {
            tag = "size-full-800 radius-small",
            paddingLeftWithCheck = 0,
            paddingLeftWithoutCheck = a1.Padding.Small,
            paddingRight = a1.Padding.Small,
        },
        wrapper = {gap = a1.Size.Size_150},
        icon = {tag = "size-500", size = IconSize.Small},
        text = {tag = "text-body-small"},
        title = {tag = "text-caption-small", checkColumnWidth = a1.Size.Size_600},
        check = {tag = "size-600-400", size = a1.Size.Size_400},
        chevron = {size = IconSize.Small},
        groupPadding = {size = a1.Padding.Small},
    }
    v2[InputSize.Medium] = {
        container = {
            tag = "size-full-1000 radius-medium",
            paddingLeftWithCheck = 0,
            paddingLeftWithoutCheck = a1.Size.Size_250,
            paddingRight = a1.Size.Size_250,
        },
        wrapper = {gap = a1.Size.Size_150},
        icon = {tag = "size-500", size = IconSize.Medium},
        text = {tag = "text-body-medium"},
        title = {tag = "text-caption-medium", checkColumnWidth = a1.Size.Size_700},
        check = {tag = "size-700-500", size = a1.Size.Size_500},
        chevron = {size = IconSize.Medium},
        groupPadding = {size = a1.Padding.Small},
    }
    v2[InputSize.Large] = {
        container = {
            tag = "size-full-1200 radius-medium",
            paddingLeftWithCheck = 0,
            paddingLeftWithoutCheck = a1.Size.Size_350,
            paddingRight = a1.Size.Size_350,
        },
        wrapper = {gap = a1.Padding.Small},
        icon = {tag = "size-600", size = IconSize.Large},
        text = {tag = "text-body-large"},
        title = {tag = "text-caption-large", checkColumnWidth = a1.Size.Size_800},
        check = {tag = "size-800-600", size = a1.Size.Size_600},
        chevron = {size = IconSize.Large},
        groupPadding = {size = a1.Padding.Small},
    }

    return {
        common = v1,
        sizes = v2,
        isScrollable = {[false] = {submenuContent = {tag = "col auto-xy"}}, [true] = {submenuContent = {tag = ""}}},
        defaultSize = {container = {tag = "auto-x"}},
    }
end

return function(a1, a2, a3)
    -- Line: 134
    -- upvalues: VariantsContext (val), variantsMap (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("BaseMenuItem", variantsMap, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.defaultSize, v1.isScrollable[a3])
end