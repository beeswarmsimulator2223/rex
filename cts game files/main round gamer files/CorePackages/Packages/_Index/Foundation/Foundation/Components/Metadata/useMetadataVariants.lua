-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.useMetadataVariants
-- Decompile time: 2.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)
local IconSize = require(Foundation.Enums.IconSize)
local MetadataSize = require(Foundation.Enums.MetadataSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

require(Foundation.Providers.Style.Tokens)

local function variantsFactory(a1) -- Line: 43; upvalues: IconSize (val), AvatarIconSize (val), MetadataSize (val)
    local v1 = {
        container = {tag = "row align-y-center auto-xy"},
        item = {tag = "row align-y-center auto-xy"},
        truncatedItem = {tag = "row align-y-center shrink auto-xy"},
        text = {tag = "auto-xy content-default", openTypeFeatures = "zero, ss03"},
        truncatedText = {tag = "shrink auto-xy text-truncate-split content-default"},
        wrappedText = {
            tag = "shrink auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split content-default",
        },
        accessory = {
            avatarTag = "auto-xy padding-right-xxsmall",
            iconSize = IconSize.Small,
            avatarSize = AvatarIconSize.Small,
            style = a1.Color.Content.Default,
            width = a1.Size.Size_400,
            avatarWidth = a1.Size.Size_400 + a1.Padding.XXSmall,
        },
    }
    local v2 = {
        Font = a1.Typography.BodySmall.Font,
        FontSize = a1.Typography.CaptionSmall.FontSize,
        LineHeight = a1.Typography.CaptionSmall.LineHeight,
    }
    local v3 = {}
    v3[MetadataSize.Medium] = {
        text = {tag = "text-body-medium", fontStyle = a1.Typography.BodyMedium},
        truncatedText = {tag = "text-body-medium"},
        wrappedText = {tag = "text-body-medium"},
        item = {tag = "gap-xsmall", gap = a1.Gap.XSmall},
        truncatedItem = {tag = "gap-xsmall"},
    }
    v3[MetadataSize.Small] = {
        text = {tag = "text-body-small", fontStyle = a1.Typography.BodySmall},
        truncatedText = {tag = "text-body-small"},
        wrappedText = {tag = "text-body-small"},
        item = {tag = "gap-xsmall", gap = a1.Gap.XSmall},
        truncatedItem = {tag = "gap-xsmall"},
    }
    v3[MetadataSize.XSmall] = {
        text = {fontStyle = v2, fontStyleOverride = v2},
        item = {tag = "gap-xxsmall", gap = a1.Gap.XXSmall},
        truncatedItem = {tag = "gap-xxsmall"},
        accessory = {
            iconSize = IconSize.XSmall,
            avatarSize = AvatarIconSize.XSmall,
            width = a1.Size.Size_300,
            avatarWidth = a1.Size.Size_300 + a1.Padding.XXSmall,
        },
    }
    local v4 = {[true] = {container = {tag = "gap-small"}}, [false] = {container = {tag = "gap-xsmall"}}}

    return {
        common = v1,
        sizes = v3,
        spacing = {
            [MetadataSize.Medium] = v4,
            [MetadataSize.Small] = v4,
            [MetadataSize.XSmall] = {
                [true] = {container = {tag = "gap-xsmall"}},
                [false] = {container = {tag = "gap-xxsmall"}},
            },
        },
    }
end

return function(a1, a2, a3)
    -- Line: 122
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("Metadata", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.spacing[a2][a3])
end