-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutPageHeader
-- Decompile time: 3.60 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local canGoBack = require(Parent.Navigation).canGoBack
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ClearTryOns = (require(Parent.AvatarExperienceRodux)).Actions.ClearTryOns
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlags.FFlagAXEnableExpiredUserLookCheckout

return React.memo(function()
    -- Line: 21
    -- upvalues: FFlagAXEnableExpiredUserLookCheckout (val), useDispatch (val), useNavigation (val), Foundation (val)
    -- upvalues: useAvatarRoute (val), useLocalization (val), React (val), AvatarScreen (val), ClearTryOns (val)
    -- upvalues: canGoBack (val)
    local u3 = if not FFlagAXEnableExpiredUserLookCheckout then nil else useDispatch()
    local u5 = useNavigation()
    local v1 = Foundation.Hooks.useTokens()
    local u13 = if not FFlagAXEnableExpiredUserLookCheckout then nil else useAvatarRoute()

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-y size-full-0 bg-surface-0 row items-center padding-x-xlarge padding-y-medium gap-medium",
        },
        {
            BackButton = React.createElement(
                Foundation.IconButton,
                {
                    icon = "chevron-large-left",
                    tag = "content-emphasis",
                    onActivated = React.useCallback(
                        function()
                            -- Line: 31
                            -- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), u13 (val), AvatarScreen (upval)
                            -- upvalues: u3 (val), ClearTryOns (upval), canGoBack (upval), u5 (val)
                            if FFlagAXEnableExpiredUserLookCheckout
                                and (u13 and u13.current and u13.current.name)
                                    == AvatarScreen.ExpiredUserLookCheckout then
                                u3(ClearTryOns())
                            end

                            if canGoBack(u5) then
                                u5.goBack()
                            end
                        end,
                        {
                            u5,
                            if not FFlagAXEnableExpiredUserLookCheckout then nil else u13,
                            if not FFlagAXEnableExpiredUserLookCheckout then nil else u3,
                        }
                    ),
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
            Title = React.createElement(
                Foundation.Text,
                {
                    tag = "grow auto-y text-title-large content-emphasis",
                    Text = (useLocalization({checkoutTitle = "Feature.Catalog.Header.Checkout"})).checkoutTitle,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
            Spacer = React.createElement(
                Foundation.View,
                {Size = UDim2.fromOffset(v1.Size.Size_1000, 0)}
            ),
        }
    )
end)