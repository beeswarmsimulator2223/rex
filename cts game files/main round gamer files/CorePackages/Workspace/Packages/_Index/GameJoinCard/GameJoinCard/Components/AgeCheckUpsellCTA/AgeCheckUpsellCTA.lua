-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.AgeCheckUpsellCTA.AgeCheckUpsellCTA
-- Decompile time: 3.91 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Button = Foundation.Button
local Divider = Foundation.Divider
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DividerVariant = Foundation.Enums.DividerVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local SharedFlags = require(Parent.SharedFlags)
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local u39 = FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), React (val), View (val), Divider (val), DividerVariant (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), IconVariant (val), Text (val), Button (val), u39 (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        unlock = "Feature.ExperienceDetails.PlayButtonText.Unlock",
        bodyText = "Feature.FAE.CheckIfYouCanJoinGame",
    })
    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Banner = React.createElement(
                View,
                {tag = "col size-full-0 auto-y", LayoutOrder = 1},
                {
                    TopDivider = React.createElement(
                        Divider,
                        {LayoutOrder = 1, variant = DividerVariant.Default}
                    ),
                    BannerContent = React.createElement(
                        View,
                        {
                            tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y padding-y-medium",
                            LayoutOrder = 2,
                        },
                        {
                            BannerIcon = React.createElement(
                                Icon,
                                {
                                    tag = "content-emphasis",
                                    name = IconName.LockClosed,
                                    size = IconSize.Large,
                                    variant = IconVariant.Regular,
                                }
                            ),
                            BannerText = React.createElement(
                                Text,
                                {
                                    tag = "shrink auto-xy text-wrap text-align-x-left text-body-medium content-emphasis",
                                    Text = v1.bodyText,
                                }
                            ),
                        }
                    ),
                }
            ),
            UnlockButton = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    ref = if not u39 then nil else a1.focusRef,
                    text = v1.unlock,
                    onActivated = a1.onUnlockPressed,
                    variant = ButtonVariant.Emphasis,
                    inputSize = InputSize.Medium,
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
end