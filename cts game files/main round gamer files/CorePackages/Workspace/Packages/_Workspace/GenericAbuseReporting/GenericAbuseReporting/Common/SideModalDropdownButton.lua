-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.SideModalDropdownButton
-- Decompile time: 3.97 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagPrefillPreciseSelectionChoices = (require(Parent.SharedFlags)).FFlagPrefillPreciseSelectionChoices

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), useLocalization (val), ControlState (val), View (val)
    -- upvalues: FFlagPrefillPreciseSelectionChoices (val), Text (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(false)
    local v3 = useLocalization({ChooseOne = "Feature.ReportAbuse.Label.ChooseOne"})
    local v4 = {u7}
    local v5 = React.useCallback(
        function(a1) -- Line: 36; upvalues: ControlState (upval), u7 (val)
            if a1 == ControlState.Hover then
                u7(true)
                return
            end

            u7(false)
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {tag = "auto-x radius-medium align-x-left align-y-center padding-xxsmall bg-shift-100"}
    local v7 = if not FFlagPrefillPreciseSelectionChoices then
        UDim2.new(0, 0, 0, 48)
    else
        UDim2.new(1, 0, 0, 48)
    v6.Size = v7
    v6.onStateChanged = v5
    v6.onActivated = a1.onActivated
    v6.LayoutOrder = if not FFlagPrefillPreciseSelectionChoices then nil else a1.layoutOrder
    v7 = {}
    local createElement_2 = React.createElement
    local v8 = {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    local Color3 = if not a1.isDropdownError then
        v1.Color.Stroke.Default.Color3
    else
        v1.Color.System.Alert.Color3
    v8.Color = Color3
    local Transparency = if not a1.isDropdownError then
        if not v2 then
            v1.Color.Stroke.Default.Transparency
        else
            v1.Color.Stroke.Emphasis.Transparency
    else
        v1.Color.System.Alert.Transparency
    v8.Transparency = Transparency
    v8.Thickness = v1.Stroke.Standard
    v7.UIStroke = createElement_2("UIStroke", v8)
    v7.UIListLayout = React.createElement(
        "UIListLayout",
        {
            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    local createElement_4 = React.createElement
    v8 = {tag = "text-truncate-split padding-left-small", LayoutOrder = 0}
    local text = a1.text or v3.ChooseOne
    v8.Text = text
    v8.TextXAlignment = Enum.TextXAlignment.Left
    v8.Size = UDim2.new(1, -44, 1, 0)
    v7.Text = createElement_4(Text, v8)
    v7.IconContainer = React.createElement(
        View,
        {tag = "auto-xy padding-right-small", LayoutOrder = 1},
        {
            Icon = React.createElement(
                Icon,
                {
                    name = "icons/actions/truncationExpand",
                    LayoutOrder = 1,
                    size = IconSize.Medium,
                }
            ),
        }
    )

    return createElement(View, v6, v7)
end