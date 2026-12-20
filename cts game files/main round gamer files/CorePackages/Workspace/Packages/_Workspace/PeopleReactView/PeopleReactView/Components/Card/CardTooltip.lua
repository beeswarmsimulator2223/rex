-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.CardTooltip
-- Decompile time: 6.26 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useDeviceOrientation = (require(Parent.RobloxAppHooks)).useDeviceOrientation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local InputSize = Foundation.Enums.InputSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local StateLayerMode = Foundation.Enums.StateLayerMode
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local Constants = require(PeopleReactView.Constants)

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), useDeviceOrientation (val), RobloxAppEnums (val), React (val), useLocalization (val)
    -- upvalues: Constants (val), View (val), StateLayerMode (val), Text (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val)
    local v1 = useTokens()
    local u9 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
    local v2 = {u9}
    local v3 = React.useMemo(
        function() -- Line: 34; upvalues: u9 (val)
            if u9 then
                return (UDim2.fromScale(1, 0))
            end

            return (UDim2.fromScale(1.75, 0))
        end,
        v2
    )
    local v4 = useLocalization({
        title = Constants.PEOPLEPAGE.CARD_TOOLTIP.LOCALIZED_STRINGS.BUY_WHAT_THEYRE_WEARING,
        description = Constants.PEOPLEPAGE.CARD_TOOLTIP.LOCALIZED_STRINGS.SELECT_AVATAR_TO_CHECKOUT_ITEMS,
        secondaryDescription = Constants.PEOPLEPAGE.CARD_TOOLTIP.LOCALIZED_STRINGS.SELECT_USERNAME_TO_VIEW_PROFILE,
        ok = Constants.PEOPLEPAGE.CARD_TOOLTIP.LOCALIZED_STRINGS.OK,
    })

    return React.createElement(
        View,
        {
            tag = "auto-y radius-medium",
            ZIndex = 2,
            backgroundStyle = v1.Inverse.Surface.Surface_0,
            Position = UDim2.new(1, v1.Size.Size_300, 0, 0),
            Size = v3,
            stateLayer = {mode = StateLayerMode.Inverse},
        },
        {
            Content = React.createElement(
                View,
                {tag = "size-full-0 auto-y col gap-medium padding-medium"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-title-large content-inverse-emphasis text-align-x-left text-wrap",
                            LayoutOrder = 1,
                            Text = v4.title,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium content-inverse-default text-align-x-left text-wrap",
                            LayoutOrder = 2,
                            Text = v4.description,
                        }
                    ),
                    SecondaryDescription = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium content-inverse-default text-align-x-left text-wrap",
                            LayoutOrder = 3,
                            Text = v4.secondaryDescription,
                        }
                    ),
                    Action = React.createElement(
                        Button,
                        {
                            LayoutOrder = 4,
                            text = v4.ok,
                            size = InputSize.Medium,
                            width = UDim.new(1, 0),
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.action,
                        }
                    ),
                }
            ),
            Arrow = React.createElement(
                View,
                {
                    tag = "size-200 radius-xsmall",
                    Rotation = 45,
                    backgroundStyle = v1.Inverse.Surface.Surface_0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0, 1, 0.5, 0),
                    stateLayer = {mode = StateLayerMode.Inverse},
                }
            ),
        }
    )
end