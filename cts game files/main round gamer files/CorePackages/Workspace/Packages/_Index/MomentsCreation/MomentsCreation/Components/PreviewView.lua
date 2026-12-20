-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.PreviewView
-- Decompile time: 2.41 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local Constants = require(MomentsCreation.Constants)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

return function(a1)
    -- Line: 28
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), React (val), View (val)
    -- upvalues: Constants (val), Button (val), Foundation (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()

    return React.createElement(
        View,
        {
            tag = "align-x-center size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            padding = {
                top = UDim.new(0, v2.Padding.Large),
                bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
                left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            },
        },
        {
            SizeConstraint = React.createElement(
                View,
                {
                    tag = "row align-x-center gap-small size-full-0 auto-y",
                    sizeConstraint = {MaxSize = Constants.BottomBarSizeConstraint},
                },
                {
                    ContinueButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                            onActivated = a1.onContinueCallback,
                            size = InputSize.Medium,
                            text = v3.PublishingCtaContinue,
                            variant = ButtonVariant.Emphasis,
                            width = UDim.new(0.5, 0),
                        }
                    ),
                    ReturnToGalleryButton = if not a1.onReturnToGalleryCallback then
                        nil
                    else
                        React.createElement(
                            Button,
                            {
                                LayoutOrder = 2,
                                fillBehavior = Foundation.Enums.FillBehavior.Fill,
                                text = v3.PublishingCtaReturn,
                                variant = ButtonVariant.Standard,
                                width = UDim.new(0.5, 0),
                                onActivated = a1.onReturnToGalleryCallback,
                                size = InputSize.Medium,
                            }
                        ),
                }
            ),
        }
    )
end