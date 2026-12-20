-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Avatar.useAvatarVariants
-- Decompile time: 4.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local UserPresence = require(Foundation.Enums.UserPresence)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorShape = require(Foundation.Enums.StatusIndicatorShape)

require(Foundation.Components.Types)

local indexBindable = require(Foundation.Utility.indexBindable)

local function variantsFactory(a1)
    -- Line: 53
    -- upvalues: AvatarSize (val), StatusIndicatorSize (val), UserPresence (val), StatusIndicatorShape (val)
    -- upvalues: StatusIndicatorVariant (val)
    local v1 = {
        container = {tag = "radius-circle"},
        avatar = {tag = "size-full radius-circle"},
        statusIndicatorMask = {
            ZIndex = 2,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -a1.Size.Size_150 / 2, 1, -a1.Size.Size_150 / 2),
            mask = a1.Color.Surface.Surface_0,
        },
    }
    local v2 = {}
    v2[AvatarSize.XSmall] = {statusIndicator = {size = StatusIndicatorSize.XSmall}}
    v2[AvatarSize.Small] = {statusIndicator = {size = StatusIndicatorSize.XSmall}}
    v2[AvatarSize.Medium] = {statusIndicator = {size = StatusIndicatorSize.Small}}
    v2[AvatarSize.Large] = {statusIndicator = {size = StatusIndicatorSize.Small}}
    v2[AvatarSize.XLarge] = {statusIndicator = {size = StatusIndicatorSize.Medium}}
    v2[AvatarSize.Pictogram] = {statusIndicator = {size = StatusIndicatorSize.Large}}
    local v3 = {[UserPresence.InExperience] = {}}
    v3[UserPresence.Away] = {
        statusIndicator = {shape = StatusIndicatorShape.Ring, variant = StatusIndicatorVariant.Neutral},
    }
    v3[UserPresence.Active] = {
        statusIndicator = {shape = StatusIndicatorShape.Circle, variant = StatusIndicatorVariant.Success},
    }
    v3[UserPresence.None] = {}
    local v4 = {}
    v4[AvatarSize.Small] = a1.Stroke.Thicker
    v4[AvatarSize.Medium] = a1.Stroke.Thicker
    v4[AvatarSize.Large] = a1.Stroke.Thicker
    v4[AvatarSize.XLarge] = a1.Stroke.Thicker
    v4[AvatarSize.Pictogram] = a1.Stroke.Thicker + a1.Stroke.Standard
    local v5 = {}
    v5[AvatarSize.XSmall] = a1.Stroke.Standard
    v5[AvatarSize.Small] = a1.Stroke.Thick
    v5[AvatarSize.Medium] = a1.Stroke.Thick
    v5[AvatarSize.Large] = a1.Stroke.Thicker
    v5[AvatarSize.XLarge] = a1.Stroke.Thicker
    v5[AvatarSize.Pictogram] = a1.Stroke.Thicker

    return {
        common = v1,
        sizes = v2,
        presence = v3,
        iconSizeStrokes = v5,
        sizeStrokes = v4,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 116
    -- upvalues: VariantsContext (val), variantsFactory (val), UserPresence (val), composeStyleVariant (val)
    -- upvalues: indexBindable (val)
    -- types: a5: boolean
    local v1 = VariantsContext.useVariants("Avatar", variantsFactory, a1)
    local v2 = not a5

    if v2 then
        v2 = true

        if a3 ~= UserPresence.Active then
            v2 = a3 == UserPresence.Away
        end
    end

    local Emphasis = if a5 then
        a4
    else
        if a3 ~= UserPresence.InExperience then a4 else a1.Color.System.Emphasis

    return composeStyleVariant(
        v1.common,
        v1.sizes[a2],
        v1.presence[a3],
        {
            container = {
                stroke = if not Emphasis then
                    nil
                else
                    {
                        Color = indexBindable(Emphasis, "Color3"),
                        Transparency = indexBindable(Emphasis, "Transparency"),
                        Thickness = if not a5 then v1.sizeStrokes[a2] else v1.iconSizeStrokes[a2],
                    },
                backgroundStyle = a4,
            },
            statusIndicator = {isVisible = v2},
        }
    )
end