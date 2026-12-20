-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Rating.useRatingVariants
-- Decompile time: 2.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local ChipSize = require(Foundation.Enums.ChipSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 40; upvalues: ChipSize (val), IconSize (val)
    local v1 = {
        container = {
            tag = "row align-y-center auto-xy radius-circle clip",
            backgroundStyle = a1.Color.ActionStandard.Background,
        },
        thumbUpSegment = {tag = "row align-x-center align-y-center shrink-1 auto-x radius-circle"},
        thumbDownSegment = {tag = "row align-x-center align-y-center auto-x radius-circle"},
        text = {contentStyle = a1.Color.ActionStandard.Foreground},
    }
    local v2 = {}
    v2[ChipSize.Small] = {
        thumbSegment = {tag = "size-0-600"},
        dividerContainer = {tag = "align-y-center size-0-600 auto-x padding-y-xsmall"},
        thumbUpIcon = {tag = "auto-xy padding-left-small padding-right-xsmall"},
        thumbDownIcon = {tag = "auto-xy padding-left-small padding-right-medium"},
        text = {tag = "shrink size-0-full auto-x text-label-small text-truncate-end padding-right-small"},
        iconSize = IconSize.XSmall,
    }
    v2[ChipSize.Medium] = {
        thumbSegment = {tag = "size-0-800"},
        dividerContainer = {tag = "align-y-center size-0-800 auto-x padding-y-small"},
        thumbUpIcon = {tag = "auto-xy padding-left-medium padding-right-xsmall"},
        thumbDownIcon = {tag = "auto-xy padding-left-medium padding-right-medium"},
        text = {tag = "shrink size-0-full auto-x text-label-medium text-truncate-end padding-right-medium"},
        iconSize = IconSize.Small,
    }
    v2[ChipSize.Large] = {
        thumbSegment = {tag = "size-0-1000"},
        dividerContainer = {tag = "align-y-center size-0-1000 auto-x padding-y-small"},
        thumbUpIcon = {tag = "auto-xy padding-left-medium padding-right-small"},
        thumbDownIcon = {tag = "auto-xy padding-left-medium padding-right-medium"},
        text = {tag = "shrink size-0-full auto-x text-label-medium text-truncate-end padding-right-large"},
        iconSize = IconSize.Medium,
    }

    return {common = v1, sizes = v2}
end

return function(a1, a2) -- Line: 93; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Rating", variantsFactory, a1)
    local v2 = v1.sizes[a2]
    local v3 = composeStyleVariant(
        v1.common,
        {
            thumbUpSegment = v2.thumbSegment,
            thumbDownSegment = v2.thumbSegment,
            text = v2.text,
        }
    )

    return {
        container = v3.container,
        thumbUpSegment = v3.thumbUpSegment,
        thumbDownSegment = v3.thumbDownSegment,
        dividerContainer = v2.dividerContainer,
        thumbUpIcon = v2.thumbUpIcon,
        thumbDownIcon = v2.thumbDownIcon,
        text = {tag = v3.text.tag, contentStyle = v3.text.contentStyle},
        iconSize = v2.iconSize,
    }
end