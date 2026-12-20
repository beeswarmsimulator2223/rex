-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.useCardHeaderVariants
-- Decompile time: 3.18 ms

local Foundation = script:FindFirstAncestor("Foundation")
local BadgeSize = require(Foundation.Enums.BadgeSize)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local IconSize = require(Foundation.Enums.IconSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 29; upvalues: CardHeaderSize (val), BadgeSize (val), IconSize (val)
    local v1 = a1.Typography.BodySmall.FontSize * a1.Typography.BodySmall.LineHeight
    local v2 = a1.Typography.BodyMedium.FontSize
        * a1.Typography.BodyMedium.LineHeight
    local v3 = {}
    v3[CardHeaderSize.XXSmall] = {
        badge = {tag = "padding-bottom-small", size = BadgeSize.XSmall},
        eyebrow = {tag = "text-body-small"},
        description = {tag = "text-body-small", lineHeight = v1},
        title = {tag = "text-title-medium"},
        titleRow = {tag = "gap-xsmall"},
        icon = {size = IconSize.Medium},
    }
    v3[CardHeaderSize.XSmall] = {
        badge = {tag = "padding-bottom-small", size = BadgeSize.XSmall},
        eyebrow = {tag = "text-body-small"},
        description = {tag = "text-body-small", lineHeight = v1},
        title = {tag = "text-title-large"},
        titleRow = {tag = "gap-xsmall"},
        icon = {size = IconSize.Medium},
    }
    v3[CardHeaderSize.Small] = {
        badge = {tag = "padding-bottom-medium", size = BadgeSize.Small},
        eyebrow = {tag = "text-body-medium"},
        description = {tag = "text-body-medium", lineHeight = v2},
        title = {tag = "text-heading-small"},
        titleRow = {gap = a1.Size.Size_150},
        icon = {size = IconSize.Large},
    }
    v3[CardHeaderSize.Medium] = {
        badge = {tag = "padding-bottom-medium", size = BadgeSize.Small},
        eyebrow = {tag = "text-body-medium"},
        description = {tag = "text-body-medium", lineHeight = v2},
        title = {tag = "text-heading-medium"},
        titleRow = {tag = "gap-small"},
        icon = {size = IconSize.Large},
    }
    v3[CardHeaderSize.Large] = {
        badge = {tag = "padding-bottom-medium", size = BadgeSize.Small},
        eyebrow = {tag = "text-body-medium"},
        description = {tag = "text-body-medium", lineHeight = v2},
        title = {tag = "text-heading-large"},
        titleRow = {tag = "gap-small"},
        icon = {size = IconSize.Large},
    }

    return {
        common = {
            header = {tag = "row gap-small size-full-0 auto-y"},
            headerText = {tag = "col fill auto-y"},
            badge = {tag = "auto-xy"},
            eyebrow = {tag = "size-full-0 auto-y text-wrap text-align-x-left content-default"},
            titleRow = {tag = "row align-y-center size-full-0 auto-y padding-y-xxsmall"},
            title = {tag = "shrink auto-xy text-wrap text-align-x-left content-emphasis"},
            description = {
                tag = "size-full-0 auto-y padding-bottom-xxsmall text-wrap text-align-x-left content-default",
            },
        },
        headerSizes = v3,
        singleLine = {[true] = {header = {tag = "align-y-center"}}, [false] = {header = {tag = "align-y-top"}}},
    }
end

return function(a1, a2, a3)
    -- Line: 103
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("CardHeader", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.headerSizes[a2], v1.singleLine[a3])
end