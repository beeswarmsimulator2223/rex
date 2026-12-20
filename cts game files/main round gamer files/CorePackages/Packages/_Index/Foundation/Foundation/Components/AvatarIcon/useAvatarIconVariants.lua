-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AvatarIcon.useAvatarIconVariants
-- Decompile time: 3.12 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)

require(Foundation.Components.Types)

local indexBindable = require(Foundation.Utility.indexBindable)

local function composeStroke(a1, a2) -- Line: 18; upvalues: indexBindable (val); types: a2: number?
    if a1 and a2 then
        return {
            container = {
                stroke = {
                    Color = indexBindable(a1, "Color3"),
                    Transparency = indexBindable(a1, "Transparency"),
                    Thickness = a2,
                },
            },
        }
    end

    return {}
end

local function variantsFactory(a1) -- Line: 34; upvalues: AvatarIconSize (val)
    local v1 = {}
    local v2 = {}
    v2[AvatarIconSize.XSmall] = a1.Stroke.Standard
    v2[AvatarIconSize.Small] = a1.Stroke.Standard
    v2[AvatarIconSize.Medium] = a1.Stroke.Thick
    v2[AvatarIconSize.Large] = a1.Stroke.Thicker
    v2[AvatarIconSize.XLarge] = a1.Stroke.Thicker
    v1[true] = v2
    v1[false] = {}
    local v3 = {}
    v3[AvatarIconSize.XSmall] = {container = {size = a1.Size.Size_300}}
    v3[AvatarIconSize.Small] = {container = {size = a1.Size.Size_400}}
    v3[AvatarIconSize.Medium] = {container = {size = a1.Size.Size_500}}
    v3[AvatarIconSize.Large] = {container = {size = a1.Size.Size_600}}
    v3[AvatarIconSize.XLarge] = {container = {size = a1.Size.Size_700}}

    return {
        strokes = v1,
        common = {container = {tag = "radius-circle"}, avatar = {tag = "size-full radius-circle"}},
        sizes = v3,
    }
end

return function(a1, a2, a3)
    -- Line: 66
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val), composeStroke (val)
    local v1 = VariantsContext.useVariants("AvatarIcon", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], (composeStroke(a3, v1.strokes[a3 ~= nil][a2])))
end