-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.TextOverlay.TextOverlayView
-- Decompile time: 5.93 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local View = Foundation.View
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)

return function(a1)
    -- Line: 25
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), CreationFlowContext (val), useCallback (val)
    -- upvalues: View (val), Button (val), Foundation (val), CreationFlowLocalization (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = React.useContext(CreationFlowContext)

    return React.createElement(
        View,
        {
            tag = "align-x-center auto-y align-y-bottom anchor-bottom-center col gap-large position-bottom-center size-full-0",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v2.Padding.Small),
                    PaddingBottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Small))),
                    PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                    PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
                }
            ),
            Nav = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "align-x-center align-y-center auto-y gap-small row size-full-0 flex-x-between",
                },
                {
                    BackButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.getLocalization(CreationFlowLocalization.GeneralCtaBack),
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = useCallback(
                                function() -- Line: 30; upvalues: a1 (val)
                                    if a1.onTextOverlayDiscard then
                                        a1.onTextOverlayDiscard()
                                    end
                                end,
                                {a1.onTextOverlayDiscard}
                            ),
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                    DoneButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.getLocalization(CreationFlowLocalization.GeneralCtaDone),
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = useCallback(
                                function() -- Line: 36; upvalues: a1 (val)
                                    if a1.onTextOverlaySave then
                                        a1.onTextOverlaySave()
                                    end
                                end,
                                {a1.onTextOverlaySave}
                            ),
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                }
            ),
        }
    )
end