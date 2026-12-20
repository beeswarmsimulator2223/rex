-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.OfferExpiryBadge.OfferExpiryBadge
-- Decompile time: 2.32 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRemainingTimeText = require(AvatarExperienceCommon.Hooks.useRemainingTimeText)
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeShape = Foundation.Enums.BadgeShape
local IconVariant = Foundation.Enums.IconVariant
local IconPosition = Foundation.Enums.IconPosition

return function(a1)
    -- Line: 21
    -- upvalues: useRemainingTimeText (val), useLocalization (val), React (val), Foundation (val), BuilderIcons (val)
    -- upvalues: IconVariant (val), IconPosition (val), BadgeVariant (val), BadgeShape (val)
    -- types: a1: table
    local v1 = useRemainingTimeText(a1.expirationTimeInUTC)
    local v2 = useLocalization({endTime = {"Feature.InExperienceShop.Label.EndTime", timeRemaining = v1 or ""}})

    if v1 ~= nil then
        return (React.createElement(
            Foundation.Badge,
            {
                LayoutOrder = a1.layoutOrder,
                icon = {
                    name = BuilderIcons.Icon.Clock,
                    variant = IconVariant.Filled,
                    position = IconPosition.Left,
                },
                text = v2.endTime,
                variant = BadgeVariant.Standard,
                shape = BadgeShape.Box,
            }
        ))
    end

    return nil
end