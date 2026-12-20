-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextOverlayToolbar
-- Decompile time: 5.03 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local View = Foundation.View
local useCallback = React.useCallback
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local TextAlignmentButton = require(MomentsCreation.Components.TextOverlay.TextAlignmentButton)
local TextColorButton = require(MomentsCreation.Components.TextOverlay.TextColorButton)
local TextColorSwatchRow = require(MomentsCreation.Components.TextOverlay.TextColorSwatchRow)
local TextFontButton = require(MomentsCreation.Components.TextOverlay.TextFontButton)
local TextFontRow = require(MomentsCreation.Components.TextOverlay.TextFontRow)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 47
    -- upvalues: useTokens (val), useState (val), useCallback (val), FFlagMomentsTextOverlayV2Redesign (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val), React (val), View (val)
    -- upvalues: TextFontButton (val), TextColorButton (val), TextAlignmentButton (val), TextColorSwatchRow (val)
    -- upvalues: TextFontRow (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useTokens()
    local u6, u7 = useState(nil)
    local v2 = {u6}
    local v3 = useCallback(
        function()
            -- Line: 59
            -- upvalues: u6 (val), FFlagMomentsTextOverlayV2Redesign (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), makeCreationEventFields (upval), u7 (val)
            local v1 = if u6 ~= "Color" then "Color" else nil

            if FFlagMomentsTextOverlayV2Redesign then
                fireAnalyticsEvent(
                    EventNames.EditingFlowTextOverlayColorPickerToggled,
                    makeCreationEventFields.makeTextOverlayEventFields({buttonToggled = if v1 == nil then "close" else "open"})
                )
            end

            u7(v1)
        end,
        v2
    )
    local v4 = {u6}
    local v5 = useCallback(
        function()
            -- Line: 72
            -- upvalues: u6 (val), FFlagMomentsTextOverlayV2Redesign (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), makeCreationEventFields (upval), u7 (val)
            local v1 = if u6 ~= "Font" then "Font" else nil

            if FFlagMomentsTextOverlayV2Redesign then
                fireAnalyticsEvent(
                    EventNames.EditingFlowTextOverlayFontToolbarToggled,
                    makeCreationEventFields.makeTextOverlayEventFields({buttonToggled = if v1 == nil then "close" else "open"})
                )
            end

            u7(v1)
        end,
        v4
    )

    if not a1.isKeyboardVisible and FFlagMomentsTextOverlayV2Redesign then
        local createElement = React.createElement
        local v6 = {
            tag = "col align-x-center gap-medium position-bottom-center anchor-bottom-center size-full-0 auto-y",
            ZIndex = 10,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        }
        v6.padding = {bottom = UDim.new(0, v1.Padding.Large)}
        local v7 = {}
        local createElement_2 = React.createElement
        local v8 = {
            LayoutOrder = 1,
            tag = "row gap-xsmall auto-xy",
            padding = {
                left = UDim.new(0, v1.Padding.Large),
                right = UDim.new(0, v1.Padding.Large),
            },
        }
        local v9 = {
            FontButton = if not FFlagMomentsTextOverlayV2Redesign then
                nil
            else
                React.createElement(
                    TextFontButton,
                    {LayoutOrder = 1, expanded = u6 == "Font", onToggle = v5}
                ),
        }
        v9.ColorButton = if not FFlagMomentsTextOverlayV2Redesign then
            nil
        else
            React.createElement(
                TextColorButton,
                {LayoutOrder = 2, expanded = u6 == "Color", onToggle = v3}
            )
        v9.AlignmentButton = if not FFlagMomentsTextOverlayV2Redesign then
            nil
        else
            React.createElement(
                TextAlignmentButton,
                {LayoutOrder = 3, controller = controller}
            )
        v7.IconRow = createElement_2(View, v8, v9)
        v7.SwatchRow = if not FFlagMomentsTextOverlayV2Redesign or u6 ~= "Color" then
            nil
        else
            React.createElement(
                TextColorSwatchRow,
                {LayoutOrder = 2, controller = controller}
            )
        v7.FontRow = if not FFlagMomentsTextOverlayV2Redesign or u6 ~= "Font" then
            nil
        else
            React.createElement(
                TextFontRow,
                {LayoutOrder = 3, controller = controller}
            )

        return createElement(View, v6, v7)
    end

    return nil
end