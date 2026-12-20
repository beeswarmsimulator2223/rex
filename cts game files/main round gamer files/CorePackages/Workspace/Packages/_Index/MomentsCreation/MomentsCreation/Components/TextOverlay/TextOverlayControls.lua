-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextOverlayControls
-- Decompile time: 7.56 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local Knob = Foundation.Knob
local Slider = Foundation.Slider
local View = Foundation.View
local useCallback = React.useCallback
local useMemo = React.useMemo
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local Constants = require(MomentsCreation.Constants)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local FFlagMomentsTextOverlayTopNav = require(MomentsCreation.Flags.FFlagMomentsTextOverlayTopNav)

return function(a1)
    -- Line: 47
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), useMemo (val), Signals (val), Constants (val)
    -- upvalues: useSignalState (val), useCallback (val), Dash (val), FFlagMomentsTextOverlayTopNav (val), React (val)
    -- upvalues: View (val), Slider (val), Knob (val), Foundation (val), Button (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()
    local u8 = FFlagMomentsTextOverlayV2Redesign
    local v4 = {controller, u8}
    local v5 = useSignalState(
        (useMemo(
            function() -- Line: 58; upvalues: Signals (upval), u8 (val), Constants (upval), controller (val)
                return Signals.createComputed(function(a1)
                    -- Line: 59
                    -- upvalues: u8 (upval), Constants (upval), controller (upval)
                    if u8 then
                        return Constants.TextOverlay.DefaultFontSize
                    end

                    local v1 = controller.getActiveSession(a1)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.textOverlayStyle.fontSize
                    end

                    return Constants.TextOverlay.DefaultFontSize
                end)
            end,
            v4
        ))
    )
    local v6 = {controller}
    v4 = useCallback(
        function(a1) -- Line: 71; upvalues: controller (val), Dash (upval); types: a1: number
            local v1 = controller.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 == nil then
                return
            end

            v1.update({
                Dash.joinDeep(
                    v3,
                    {textOverlayStyle = {fontSize = a1}}
                ),
            })
        end,
        v6
    )
    local v7 = {controller}
    local v8 = useCallback(
        function() -- Line: 84; upvalues: controller (val)
            controller.discardActiveTool()
        end,
        v7
    )
    local v9 = {controller}
    v6 = useCallback(
        function() -- Line: 88; upvalues: controller (val)
            controller.commitActiveTool()
        end,
        v9
    )

    if FFlagMomentsTextOverlayTopNav then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-bottom gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            padding = {
                top = UDim.new(0, v2.Padding.Small),
                bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Small))),
                left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            },
        },
        {
            FontSizeSlider = if not u8 then
                React.createElement(
                    Slider,
                    {
                        LayoutOrder = 1,
                        knob = React.createElement(
                            Knob,
                            {size = Foundation.Enums.InputSize.Large}
                        ),
                        knobVisibility = Foundation.Enums.Visibility.Always,
                        onValueChanged = v4,
                        size = Foundation.Enums.InputSize.XSmall,
                        range = NumberRange.new(Constants.TextOverlay.MinFontSize, Constants.TextOverlay.MaxFontSize),
                        value = math.clamp(v5, Constants.TextOverlay.MinFontSize, Constants.TextOverlay.MaxFontSize),
                        variant = Foundation.Enums.SliderVariant.Standard,
                    }
                )
            else
                nil,
            Nav = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row flex-x-between align-x-center align-y-center gap-small size-full-0 auto-y",
                },
                {
                    BackButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.GeneralCtaBack,
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = v8,
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                    DoneButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.GeneralCtaDone,
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = v6,
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                }
            ),
        }
    )
end