-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.useCardVariants
-- Decompile time: 5.24 ms

local Foundation = script:FindFirstAncestor("Foundation")
local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local CardHeight = require(Foundation.Enums.CardHeight)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local CardVariant = require(Foundation.Enums.CardVariant)

require(script.Parent.cardMediaLayout)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1)
    -- Line: 34
    -- upvalues: CardDensity (val), CardHeaderSize (val), CardVariant (val), CardHeight (val), CardMediaPlacement (val)
    local u6 = {
        [CardDensity.Compact] = {
            container = {tag = "radius-medium"},
            content = {tag = "padding-medium"},
            actionsPadding = {tag = "padding-medium"},
        },
    }
    u6[CardDensity.Default] = {
        container = {tag = "radius-large"},
        content = {tag = "padding-large"},
        actionsPadding = {tag = "padding-large"},
    }
    u6[CardDensity.Comfortable] = {
        container = {tag = "radius-large"},
        content = {tag = "padding-xlarge"},
        actionsPadding = {tag = "padding-xlarge"},
    }
    local v1 = {
        [CardHeaderSize.XXSmall] = {content = {tag = "gap-medium"}},
        [CardHeaderSize.XSmall] = {content = {tag = "gap-medium"}},
        [CardHeaderSize.Small] = {content = {tag = "gap-medium"}},
        [CardHeaderSize.Medium] = {content = {tag = "gap-large"}},
        [CardHeaderSize.Large] = {content = {tag = "gap-large"}},
    }
    local v2 = {
        [CardVariant.Standard] = {container = {tag = "stroke-standard stroke-default"}},
        [CardVariant.Emphasis] = {container = {tag = "bg-shift-200"}},
    }
    local v3 = {
        [CardHeight.Fit] = {container = {tag = "size-full-0 auto-y"}, body = {tag = "size-full-0 auto-y"}},
        [CardHeight.Fill] = {container = {tag = "fill self-stretch size-full-0"}, body = {tag = "size-full"}},
    }
    local v4 = {body = {tag = "row"}, content = {tag = "fill"}}
    local v5 = {body = {tag = "col"}, content = {tag = "size-full-0"}}
    local v6 = {
        [CardMediaPlacement.Start] = v4,
        [CardMediaPlacement.End] = v4,
        [CardMediaPlacement.Bottom] = v5,
        [CardMediaPlacement.Background] = v5,
    }

    local function buildMediaByPlacement(a1, a2, a3, a4)
        -- Line: 113
        -- upvalues: CardMediaPlacement (upval), u6 (val)
        -- types: a2: string, a3: string, a4: string
        local v1 = {
            [CardMediaPlacement.Start] = {media = {tag = a2}},
            [CardMediaPlacement.End] = {media = {tag = a3}},
            [CardMediaPlacement.Bottom] = {media = {tag = a4}},
        }
        v1[CardMediaPlacement.Background] = {media = {tag = ("size-full %*"):format(u6[a1].container.tag)}}

        return v1
    end

    local v7 = {}
    v7[CardDensity.Compact] = (buildMediaByPlacement(CardDensity.Compact, "radius-left-medium", "radius-right-medium", "radius-bottom-medium"))
    v7[CardDensity.Default] = (buildMediaByPlacement(CardDensity.Default, "radius-left-large", "radius-right-large", "radius-bottom-large"))
    v7[CardDensity.Comfortable] = (buildMediaByPlacement(CardDensity.Comfortable, "radius-left-large", "radius-right-large", "radius-bottom-large"))

    return {
        common = {
            container = {tag = "clip"},
            content = {tag = "col auto-y"},
            children = {tag = "col gap-large size-full-0 auto-y"},
            actions = {tag = "row gap-small auto-xy"},
        },
        densities = u6,
        headerSizes = v1,
        variants = v2,
        heights = v3,
        bodyByPlacement = v6,
        mediaByDensity = v7,
    }
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 159
    -- upvalues: VariantsContext (val), variantsFactory (val), CardMediaPlacement (val), composeStyleVariant (val)
    -- types: a7: boolean
    local v1 = VariantsContext.useVariants("Card", variantsFactory, a1)
    local v2 = v1.densities[a3]
    local placement = if not a6 then CardMediaPlacement.Bottom else a6.placement
    local v3 = composeStyleVariant(v1.common, v2, v1.headerSizes[a4], v1.variants[a2], v1.heights[a5], v1.bodyByPlacement[placement], v1.mediaByDensity[a3][placement])

    if not a7 then
        v3 = composeStyleVariant(
            v3,
            {actions = v2.actionsPadding}
        )
    end

    return v3
end