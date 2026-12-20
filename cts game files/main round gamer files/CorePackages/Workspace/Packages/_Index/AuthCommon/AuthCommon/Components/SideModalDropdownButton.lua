-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.SideModalDropdownButton
-- Decompile time: 3.92 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), ControlState (val), View (val), Text (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3, u7 = React.useState(false)
    local v4 = {u7}
    local v5 = React.useCallback(
        function(a1) -- Line: 34; upvalues: ControlState (upval), u7 (val)
            if a1 == ControlState.Hover then
                u7(true)
                return
            end

            u7(false)
        end,
        v4
    )
    local v6 = a1.height or 40
    v4 = if not a1.fixSizeToParent then 0 else 1
    local v7 = if not (a1.chevronInset ~= nil) then
        40
    else
        v2.Size.Size_900 + a1.chevronInset
    local createElement = React.createElement
    local v8 = {
        Size = UDim2.new(v4, 0, 0, v6),
        tag = {
            ["auto-x"] = not a1.fixSizeToParent,
            ["radius-medium"] = true,
            ["align-x-left"] = true,
            ["align-y-center"] = true,
            ["padding-xxsmall"] = not v1,
            ["padding-y-xxsmall"] = v1,
            ["padding-left-xxsmall"] = v1,
            ["bg-shift-100"] = true,
        },
        onStateChanged = v5,
        onActivated = a1.onActivated,
        backgroundStyle = a1.backgroundColorToken,
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    local Color3 = if not a1.isDropdownError then
        v2.Color.Stroke.Default.Color3
    else
        v2.Color.System.Alert.Color3
    v10.Color = Color3
    local Transparency = if not a1.isDropdownError then
        if not v3 then
            v2.Color.Stroke.Default.Transparency
        else
            v2.Color.Stroke.Emphasis.Transparency
    else
        v2.Color.System.Alert.Transparency
    v10.Transparency = Transparency
    v10.Thickness = v2.Stroke.Standard
    v9.UIStroke = createElement_2("UIStroke", v10)
    v9.UIListLayout = React.createElement(
        "UIListLayout",
        {
            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    v9.Text = React.createElement(
        Text,
        {
            tag = "text-truncate-split padding-left-small",
            LayoutOrder = 0,
            Text = a1.text or "",
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.new(1, -v7, 1, 0),
        }
    )
    v9.IconContainer = React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = {["auto-xy"] = true, ["padding-right-small"] = not v1},
            padding = if not v1 then nil else {right = UDim.new(0, a1.chevronInset)},
        },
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

    return createElement(View, v8, v9)
end