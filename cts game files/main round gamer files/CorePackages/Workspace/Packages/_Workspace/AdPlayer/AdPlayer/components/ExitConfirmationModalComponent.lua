-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.ExitConfirmationModalComponent
-- Decompile time: 3.48 ms

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local AdsDisplayOrder = require(Parent.AdGuiInteractivity).AdsDisplayOrder
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u30 = {confirmationText = "CoreScripts.Ads.Label.RewardedVideoExitConfirmation"}

return function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), u30 (val), React (val), AdsDisplayOrder (val), View (val)
    -- upvalues: StateLayerAffordance (val), Text (val), Button (val), FillBehavior (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        "ScreenGui",
        {
            IgnoreGuiInset = true,
            DisplayOrder = AdsDisplayOrder.Modal,
            Enabled = a1.Enabled,
        },
        {
            modal = React.createElement(
                View,
                {
                    tag = "anchor-center-center position-center-center bg-over-media-0 radius-medium padding-x-xxlarge padding-y-xxlarge",
                    Size = UDim2.fromOffset(440, 164),
                    onActivated = function() -- Line: 35
                    end,
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                {
                    React.createElement(
                        Text,
                        {
                            tag = "size-full-1100 position-top-center anchor-top-center text-align-x-left",
                            TextScaled = true,
                            Text = (useLocalization(u30)).confirmationText,
                        }
                    ),
                    buttonContainer = React.createElement(
                        View,
                        {
                            tag = "size-full-1200 anchor-bottom-center position-bottom-center row gap-medium flex-fill",
                        },
                        {
                            cancelExitButton = React.createElement(
                                Button,
                                {
                                    text = "Continue",
                                    fillBehavior = FillBehavior.Fill,
                                    width = UDim.new(1, 0),
                                    variant = ButtonVariant.Emphasis,
                                    onActivated = a1.onCancel,
                                }
                            ),
                            confirmExitButton = React.createElement(
                                Button,
                                {
                                    text = "Exit",
                                    LayoutOrder = 2,
                                    fillBehavior = FillBehavior.Fill,
                                    width = UDim.new(1, 0),
                                    variant = ButtonVariant.Standard,
                                    onActivated = a1.onConfirm,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end