-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.EditorTopNav
-- Decompile time: 5.88 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local View = Foundation.View
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), useDeviceInsets (val), useCreationFlowStrings (val), React (val)
    -- upvalues: GradientBackdrop (val), View (val), Foundation (val), Icon (val), BuilderIcons (val), Button (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local v3 = useCreationFlowStrings()
    local v4 = a1.zIndex or 1

    return React.createElement(
        React.Fragment,
        nil,
        {
            TopScrim = React.createElement(
                GradientBackdrop,
                {
                    rotation = 90,
                    startingTransparency = 0.4,
                    color3 = Color3.new(0, 0, 0),
                    cornerRadius = UDim.new(0, v1.Radius.Large),
                    size = UDim2.new(1, 0, 0, v2.top + v1.Size.Size_2000 + v1.Size.Size_1600),
                    zIndex = v4,
                }
            ),
            Nav = React.createElement(
                View,
                {
                    tag = "row flex-x-between align-y-center position-top-center anchor-top-center size-full-0 auto-y",
                    padding = {
                        top = UDim.new(0, v2.top + v1.Padding.Medium),
                        left = UDim.new(0, v2.left + v1.Padding.Medium),
                        right = UDim.new(0, v2.right + v1.Padding.Medium),
                    },
                    ZIndex = v4 + 1,
                },
                {
                    BackButton = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy padding-small radius-circle",
                            onActivated = a1.onBack,
                            stateLayer = {
                                affordance = Foundation.Enums.StateLayerAffordance.Background,
                            },
                            testId = a1.backTestId,
                        },
                        {
                            BackIcon = React.createElement(
                                Icon,
                                {
                                    name = BuilderIcons.Icon.ChevronLargeLeft,
                                    size = Foundation.Enums.IconSize.Large,
                                    style = v1.Color.Content.Emphasis,
                                }
                            ),
                        }
                    ),
                    SaveButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.GeneralCtaSave,
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = a1.onSave,
                            size = Foundation.Enums.InputSize.Medium,
                            testId = a1.saveTestId,
                        }
                    ),
                }
            ),
        }
    )
end