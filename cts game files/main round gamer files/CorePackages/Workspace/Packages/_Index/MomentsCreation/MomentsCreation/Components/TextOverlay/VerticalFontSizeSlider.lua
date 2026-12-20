-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.VerticalFontSizeSlider
-- Decompile time: 9.10 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local GuiService = game:GetService("GuiService")
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Knob = Foundation.Knob
local Slider = Foundation.Slider
local View = Foundation.View
local useCallback = React.useCallback
local useMemo = React.useMemo
local useRef = React.useRef
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local FFlagMomentsTextOverlayFontSliderTouchArea = require(MomentsCreation.Flags.FFlagMomentsTextOverlayFontSliderTouchArea)
local FontSizeTouchArea = require(MomentsCreation.Components.TextOverlay.FontSizeTouchArea)
local computeRotatedTrackFraction = require(MomentsCreation.Utils.computeRotatedTrackFraction)
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local MinFontSize = Constants.TextOverlay.MinFontSize
local TreatmentMaxFontSize = Constants.TextOverlay.TreatmentMaxFontSize

local function toGuiInputPosition(a1, a2) -- Line: 80; upvalues: GuiService (val); types: a1: userdata, a2: userdata
    local v1 = a2:FindFirstAncestorWhichIsA("ScreenGui")

    if v1 ~= nil and v1.IgnoreGuiInset then
        return a1
            + GuiService:GetInsetArea(if v1.ScreenInsets ~= Enum.ScreenInsets.DeviceSafeInsets then Enum.ScreenInsets.None else Enum.ScreenInsets.DeviceSafeInsets).Min
    end

    return a1
end

return function(a1)
    -- Line: 97
    -- upvalues: useTokens (val), useDeviceInsets (val), useMemo (val), Signals (val), Constants (val)
    -- upvalues: useSignalState (val), useCallback (val), Dash (val), FFlagMomentsTextOverlayV2Redesign (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val)
    -- upvalues: FFlagMomentsTextOverlayFontSliderTouchArea (val), useRef (val), computeRotatedTrackFraction (val)
    -- upvalues: toGuiInputPosition (val), MinFontSize (val), TreatmentMaxFontSize (val), React (val), View (val)
    -- upvalues: Slider (val), Knob (val), Foundation (val), FontSizeTouchArea (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local v3 = {controller}
    local v4 = useSignalState(
        (useMemo(
            function() -- Line: 103; upvalues: Signals (upval), controller (val), Constants (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 104
                    -- upvalues: controller (upval), Constants (upval)
                    local v1 = controller.getActiveSession(a1)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.textOverlayStyle.fontSize
                    end

                    return Constants.TextOverlay.DefaultFontSize
                end)
            end,
            v3
        ))
    )
    local v5 = {controller}
    local u18 = useCallback(
        function(a1) -- Line: 113; upvalues: controller (val), Dash (upval); types: a1: number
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
        v5
    )
    local u22 = useCallback(
        function()
            -- Line: 128
            -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval)
            if FFlagMomentsTextOverlayV2Redesign then
                fireAnalyticsEvent(EventNames.EditingFlowTextOverlayFontSizeSliderUsed, makeCreationEventFields.makeTextOverlayEventFields())
            end
        end,
        {}
    )
    v5 = nil
    local v6 = nil
    local v7 = nil

    if FFlagMomentsTextOverlayFontSliderTouchArea then
        local u29 = useRef(nil)
        v5 = u29
        local v8 = {u18}
        local u35 = useCallback(
            function(a1)
                -- Line: 145
                -- upvalues: u29 (val), computeRotatedTrackFraction (upval), toGuiInputPosition (upval), u18 (val)
                -- upvalues: MinFontSize (upval), TreatmentMaxFontSize (upval)
                -- types: a1: userdata
                local current = u29.current

                if current == nil then
                    return
                end

                local v1 = computeRotatedTrackFraction(toGuiInputPosition(a1, current), current.AbsolutePosition + current.AbsoluteSize / 2, current.AbsoluteSize.X, current.AbsoluteRotation)
                u18(MinFontSize + v1 * (TreatmentMaxFontSize - MinFontSize))
            end,
            v8
        )
        local v9 = {u22, u35}
        v6 = useCallback(
            function(a1, a2) -- Line: 161; upvalues: u22 (val), u35 (val); types: a1: userdata, a2: userdata
                u22()
                u35(a2)
            end,
            v9
        )
        v9 = {u35}
        v7 = useCallback(
            function(a1, a2) -- Line: 165; upvalues: u35 (val); types: a1: userdata, a2: userdata
                u35(a2)
            end,
            v9
        )
    end

    local v10 = math.clamp(a1.mediaHeight * 0.45, 140, 320)

    return React.createElement(
        View,
        {
            Rotation = -90,
            ZIndex = 10,
            tag = {
                ["anchor-center-center"] = true,
                ["auto-xy"] = not FFlagMomentsTextOverlayFontSliderTouchArea,
            },
            Size = if not FFlagMomentsTextOverlayFontSliderTouchArea then nil else UDim2.fromOffset(v10, 48),
            Position = UDim2.new(1, -((math.max(v2.right, v1.Padding.XLarge)) + v1.Padding.Medium), 0.5, 0),
        },
        {
            Slider = React.createElement(
                Slider,
                {
                    testId = "--social-moments-creation-slider-font-size",
                    knob = React.createElement(
                        Knob,
                        {size = Foundation.Enums.InputSize.Large}
                    ),
                    knobVisibility = Foundation.Enums.Visibility.Always,
                    onDragStarted = u22,
                    onValueChanged = u18,
                    size = Foundation.Enums.InputSize.XSmall,
                    range = NumberRange.new(MinFontSize, TreatmentMaxFontSize),
                    value = math.clamp(v4, MinFontSize, TreatmentMaxFontSize),
                    variant = Foundation.Enums.SliderVariant.Standard,
                    width = UDim.new(0, v10),
                    AnchorPoint = if not FFlagMomentsTextOverlayFontSliderTouchArea then nil else Vector2.new(0.5, 0.5),
                    Position = if not FFlagMomentsTextOverlayFontSliderTouchArea then
                        nil
                    else
                        UDim2.fromScale(0.5, 0.5),
                }
            ),
            TouchArea = if not FFlagMomentsTextOverlayFontSliderTouchArea then
                nil
            else
                React.createElement(
                    FontSizeTouchArea,
                    {ZIndex = 2, touchAreaRef = v5, onDragStarted = v6, onDrag = v7}
                ),
        }
    )
end