-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.OfferCheckboxRow
-- Decompile time: 3.78 ms

local Parent = script:FindFirstAncestor("IAPExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Checkbox = Foundation.Checkbox
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeShape = Foundation.Enums.BadgeShape
local IconVariant = Foundation.Enums.IconVariant
local IconPosition = Foundation.Enums.IconPosition
local useTokens = Foundation.Hooks.useTokens
local BuilderIcons = require(Parent.BuilderIcons)
local useRemainingTimeText = require(Parent.InExperienceOffers).Hooks.useRemainingTimeText
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagEnableInExperienceOfferExpiryBadge = (require(Parent.SharedFlags)).FFlagEnableInExperienceOfferExpiryBadge

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), useRemainingTimeText (val), useLocalization (val), React (val), View (val)
    -- upvalues: Checkbox (val), Foundation (val), FFlagEnableInExperienceOfferExpiryBadge (val), Badge (val)
    -- upvalues: BuilderIcons (val), IconVariant (val), IconPosition (val), BadgeVariant (val), BadgeShape (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useRemainingTimeText(a1.expirationTimeUtc)
    local v3 = useLocalization({endTime = {"Feature.InExperienceShop.Label.EndTime", timeRemaining = v2 or ""}})
    local v4 = a1.LayoutOrder or 0
    local createElement = React.createElement
    local v5 = {
        tag = "row wrap align-x-left items-center gap-small size-full-0 auto-y",
        LayoutOrder = a1.LayoutOrder,
    }
    v5.padding = {right = UDim.new(0, v1.Size.Size_400 + v1.Gap.Medium)}
    local v6 = {
        Checkbox = React.createElement(
            Checkbox,
            {
                LayoutOrder = v4,
                size = Foundation.Enums.InputSize.XSmall,
                label = a1.label,
                isChecked = a1.isChecked,
                isDisabled = a1.isDisabled,
                onActivated = a1.onActivated,
            }
        ),
    }
    v6.ExpiryBadge = if not FFlagEnableInExperienceOfferExpiryBadge or v2 == nil then
        nil
    else
        React.createElement(
            Badge,
            {
                LayoutOrder = v4 + 1,
                icon = {
                    name = BuilderIcons.Icon.Clock,
                    variant = IconVariant.Filled,
                    position = IconPosition.Left,
                },
                text = v3.endTime,
                variant = BadgeVariant.Standard,
                shape = BadgeShape.Box,
            }
        )

    return createElement(View, v5, v6)
end