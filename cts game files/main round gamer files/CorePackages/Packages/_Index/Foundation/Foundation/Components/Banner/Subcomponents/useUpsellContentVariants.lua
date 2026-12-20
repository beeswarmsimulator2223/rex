-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Banner.Subcomponents.useUpsellContentVariants
-- Decompile time: 2.30 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local CardDensity = require(Foundation.Enums.CardDensity)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
require(script.Parent.Thumbnail)

local function variantsFactory(a1) -- Line: 26; upvalues: CardDensity (val)
    local BodySmall = a1.Typography.BodySmall

    local function descriptionSizeConstraint(a1) -- Line: 29; upvalues: BodySmall (val); types: a1: number
        return {
            MaxSize = Vector2.new((1 / 0), BodySmall.FontSize * BodySmall.LineHeight * a1),
        }
    end

    local v1 = {}
    v1[CardDensity.Compact] = {
        description = {
            sizeConstraint = {
                MaxSize = Vector2.new((1 / 0), BodySmall.FontSize * BodySmall.LineHeight * 1),
            },
        },
    }
    v1[CardDensity.Default] = {
        description = {
            sizeConstraint = {
                MaxSize = Vector2.new((1 / 0), BodySmall.FontSize * BodySmall.LineHeight * 2),
            },
        },
    }

    return {
        common = {
            container = {tag = "row align-y-center gap-medium size-full-0 auto-y"},
            content = {tag = "col fill auto-y"},
            title = {tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"},
            description = {tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis"},
        },
        densities = v1,
    }
end

return function(a1, a2) -- Line: 59; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Banner.UpsellContent", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.densities[a2])
end