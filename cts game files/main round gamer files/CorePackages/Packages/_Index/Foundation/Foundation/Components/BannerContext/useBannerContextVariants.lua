-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BannerContext.useBannerContextVariants
-- Decompile time: 4.80 ms

local Foundation = script:FindFirstAncestor("Foundation")
local BannerContextPresentation = require(Foundation.Enums.BannerContextPresentation)
local BannerContextVariant = require(Foundation.Enums.BannerContextVariant)
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Components.InternalNotice)
require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function firstLineTextPadding(a1, a2) -- Line: 23; types: a2: number
    return {top = UDim.new(0, (math.round((a1.Size.Size_600 - a2) / 2)))}
end

local function affixedContentPadding(a1, a2) -- Line: 27; types: a2: number
    return {
        top = UDim.new(0, a2),
        right = UDim.new(0, a1.Margin.Medium),
        bottom = UDim.new(0, a2),
        left = UDim.new(0, a1.Margin.Medium),
    }
end

local function variantsFactory(a1)
    -- Line: 36
    -- upvalues: BannerContextPresentation (val), IconSize (val), InputSize (val), BannerContextVariant (val)
    -- upvalues: affixedContentPadding (val)
    local v1 = {
        top = UDim.new(0, (math.round((a1.Size.Size_600 - a1.Typography.BodySmall.FontSize) / 2))),
    }
    local v2 = {
        top = UDim.new(0, (math.round((a1.Size.Size_600 - a1.Typography.BodyMedium.FontSize) / 2))),
    }
    local v3 = {
        content = {gap = "gap-large"},
        stack = {gap = "gap-xxsmall"},
        icon = {style = a1.Color.Content.Emphasis},
        message = {tag = "content-emphasis"},
        link = {tag = "content-emphasis"},
    }
    local v4 = {}
    v4[BannerContextPresentation.Inline] = {
        container = {tag = "radius-medium"},
        content = {tag = "padding-medium"},
        leading = {gap = "gap-small"},
        icon = {size = IconSize.Small},
        message = {tag = "text-body-small", padding = v1},
        link = {tag = "text-body-small", padding = v1, size = InputSize.Small},
    }
    v4[BannerContextPresentation.Affixed] = {
        leading = {gap = "gap-medium"},
        icon = {size = IconSize.Medium},
        message = {tag = "text-body-medium", padding = v2},
        link = {tag = "text-body-medium", padding = v2, size = InputSize.Medium},
    }
    local v5 = {
        [BannerContextVariant.Standard] = {},
        [BannerContextVariant.Emphasis] = {container = {tag = "bg-shift-200"}},
    }
    local v6 = {}
    v6[BannerContextPresentation.Inline] = {
        [BannerContextVariant.Standard] = {container = {tag = "stroke-standard stroke-default"}},
        [BannerContextVariant.Emphasis] = {},
    }
    local Affixed_2 = BannerContextPresentation.Affixed
    local v7 = {}
    v7[BannerContextVariant.Standard] = {
        content = {
            padding = affixedContentPadding(a1, a1.Padding.Large - a1.Stroke.Standard),
        },
        border = {
            Size = UDim2.new(1, 0, 0, a1.Stroke.Standard),
            backgroundStyle = a1.Color.Stroke.Default,
        },
    }
    v7[BannerContextVariant.Emphasis] = {content = {padding = affixedContentPadding(a1, a1.Padding.Large)}}
    v6[Affixed_2] = v7

    return {common = v3, presentations = v4, variants = v5, presentationVariants = v6}
end

return function(a1, a2, a3)
    -- Line: 129
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("BannerContext", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.presentations[a2], v1.variants[a3], v1.presentationVariants[a2][a3])
end