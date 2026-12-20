-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.CalendarGridDayLabel
-- Decompile time: 5.08 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local ControlState = require(Foundation.Enums.ControlState)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function buildDayTags(a1, a2) -- Line: 14; types: a1: boolean, a2: string?
    local v1 = {
        ["size-full text-title-small text-align-x-center text-align-y-center"] = true,
        ["radius-circle"] = not a1,
    }

    if a1 and a2 and a2 ~= "" then
        v1[a2] = true
    end

    return v1
end

return function(a1)
    -- Line: 42
    -- upvalues: useTokens (val), Constants (val), React (val), ControlState (val), Text (val), StateLayerMode (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local Color3 = if not a1.isSelected then
        if not a1.isSelectable then
            v2.Color.Content.Muted.Color3
        else
            if a1.emphasizeText then
                v2.Color.Content.Emphasis.Color3
            else
                v2.Color.Content.Muted.Color3
    else
        v2.Inverse.Content.Emphasis.Color3
    local DISABLED_TRANSPARENCY = if a1.isSelected then
        0
    else
        if not a1.isSelectable then
            Constants.DISABLED_TRANSPARENCY
        else
            if a1.emphasizeText then 0 else Constants.DISABLED_TRANSPARENCY
    local v3 = false

    if a1.highlight == true then
        v3 = not a1.isSelected
    end

    local bandRadiusTag = a1.bandRadiusTag
    local v4 = {
        ["size-full text-title-small text-align-x-center text-align-y-center"] = true,
        ["radius-circle"] = not v3,
    }

    if v3 and bandRadiusTag and bandRadiusTag ~= "" then
        v4[bandRadiusTag] = true
    end

    local useMemo = React.useMemo
    local v5 = {a1.onHoverEnter}
    local v6 = useMemo(
        function() -- Line: 57; upvalues: a1 (val), ControlState (upval)
            if a1.onHoverEnter == nil then
                return nil
            end

            return function(a1_2) -- Line: 61; upvalues: ControlState (upval), a1 (upval)
                if a1_2 == ControlState.Hover then
                    a1.onHoverEnter()
                end
            end
        end,
        v5
    )
    local createElement = React.createElement
    local v7 = {
        backgroundStyle = if not a1.isSelected then
            if not a1.highlight then nil else v2.Color.ActionStandard.Background
        else
            v2.Color.System.Contrast,
        onActivated = if not a1.isSelectable then nil else a1.onActivated,
        onStateChanged = if not a1.isSelectable then nil else v6,
        RichText = not a1.isSelectable,
    }
    local v8 = {}
    local Inverse = if not a1.isSelected then StateLayerMode.Default else StateLayerMode.Inverse
    v8.mode = Inverse
    v7.stateLayer = v8
    v7.tag = v4
    v7.testId = a1.testId
    local label = if not a1.isSelectable then ("<s>%*</s>"):format(a1.label) else a1.label
    v7.Text = label
    v7.textStyle = {Color3 = Color3, Transparency = DISABLED_TRANSPARENCY}
    local v9 = createElement(Text, v7)
    local createElement_2 = React.createElement
    v8 = {tag = "size-full", LayoutOrder = a1.LayoutOrder}
    local v10 = {}

    if not a1.bandPosition or not a1.bandSize then
        v1 = nil
    else
        local createElement_3 = React.createElement
        local v11 = {
            ZIndex = 0,
            backgroundStyle = v2.Color.ActionStandard.Background,
            Position = a1.bandPosition,
            Size = a1.bandSize,
        }
        v11.tag = if not a1.bandRadiusTag then
            nil
        else
            if a1.bandRadiusTag == "" then nil else a1.bandRadiusTag
        v1 = createElement_3(View, v11)
    end

    v10.Band = v1
    v10.Day = v9

    return createElement_2(View, v8, v10)
end