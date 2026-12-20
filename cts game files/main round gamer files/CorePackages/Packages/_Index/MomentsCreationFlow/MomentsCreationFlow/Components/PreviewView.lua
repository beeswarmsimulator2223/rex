-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.PreviewView
-- Decompile time: 2.60 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)

return function(a1)
    -- Line: 29
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), CreationFlowContext (val), View (val)
    -- upvalues: Constants (val), Button (val), Foundation (val), InputSize (val), CreationFlowLocalization (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = React.useContext(CreationFlowContext)

    return React.createElement(
        View,
        {tag = "align-x-center auto-y size-full-0", LayoutOrder = a1.layoutOrder},
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v2.Padding.Large),
                    PaddingBottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
                    PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                    PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
                }
            ),
            SizeConstraint = React.createElement(
                View,
                {
                    tag = "align-x-center auto-y gap-small row size-full-0",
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
                            text = v3.getLocalization(CreationFlowLocalization.PublishingCtaContinue),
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
                                text = v3.getLocalization(CreationFlowLocalization.PublishingCtaReturn),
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