-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiDualActionChip
-- Decompile time: 6.87 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Cryo = require(Parent.Cryo)

require(Parent.SduiCompat)

local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local withCommonProps = Foundation.Utility.withCommonProps
local IconSize = Foundation.Enums.IconSize
local StateLayerMode = Foundation.Enums.StateLayerMode
local CursorType = Foundation.Enums.CursorType

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: useCursor (val), CursorType (val), useTokens (val), React (val), withCommonProps (val)
    -- upvalues: StateLayerMode (val), View (val), Cryo (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1, v2, v3
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local position = a1.position
    local v4 = useCursor(CursorType.SmallPill)
    local v5 = useTokens()

    if not a1.leadingIconName and not a1.trailingIconName then
        return React.createElement(
            React.Fragment,
            {},
            {}
        )
    end

    local leadingOnActivated = a1.leadingOnActivated
        or function() -- Line: 50
        end
    local trailingOnActivated = a1.trailingOnActivated
        or function() -- Line: 51
        end
    local v6 = withCommonProps(
        a1,
        {
            tag = "row size-0-800 auto-x radius-circle align-y-center",
            selection = {Selectable = true, SelectionImageObject = v4},
            stateLayer = {mode = StateLayerMode.Inverse},
            backgroundStyle = v5.Color.ActionStandard.Background,
        }
    )
    local createElement = React.createElement
    local join = Cryo.Dictionary.join
    local v7 = {LayoutOrder = layoutOrder, AnchorPoint = anchorPoint, Position = position}
    local Tag = React.Tag
    v7[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local v8 = join(v6, v7)
    local v9 = {}

    if not a1.leadingIconName then
        v7 = nil
    else
        local createElement_2 = React.createElement
        v1 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            onActivated = leadingOnActivated,
        }
        v2 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v5.Radius.Large)}
            ),
        }
        local createElement_4 = React.createElement
        v3 = {
            tag = "row fill auto-xy size-full-800 align-y-center padding-left-medium padding-right-small gap-small",
        }
        local Tag_2 = React.Tag
        v3[Tag_2] = if not a1.testId then nil else ("data-testid=%*-leading"):format(a1.testId)
        local v10 = {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a1.leadingIconName,
                    variant = a1.leadingIconVariant,
                    size = IconSize.Small,
                }
            ),
        }
        v10.Text = if not a1.text or a1.text == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-x size-0-full shrink text-label-medium text-truncate-end",
                    Text = a1.text,
                    textStyle = v5.Color.ActionStandard.Foreground,
                }
            )
        v2.Content = createElement_4(View, v3, v10)
        v7 = createElement_2(View, v1, v2)
    end

    v9.LeftActionButton = v7
    v9.Divider = if not a1.leadingIconName or not a1.trailingIconName then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "bg-shift-200", Size = UDim2.new(0, 1, 0, 16)}
        )

    if not a1.trailingIconName then
        v7 = nil
    else
        local createElement_8 = React.createElement
        v1 = {
            LayoutOrder = 4,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            onActivated = trailingOnActivated,
        }
        v2 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v5.Radius.Circle)}
            ),
        }
        local createElement_10 = React.createElement
        v3 = {
            tag = "row fill auto-xy align-y-center align-x-center size-full-800 padding-right-medium padding-left-small",
        }
        local Tag_3 = React.Tag
        v3[Tag_3] = if not a1.testId then nil else ("data-testid=%*-trailing"):format(a1.testId)
        v2.Content = createElement_10(
            View,
            v3,
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = a1.trailingIconName,
                        variant = a1.trailingIconVariant,
                        size = IconSize.Small,
                    }
                ),
            }
        )
        v7 = createElement_8(View, v1, v2)
    end

    v9.RightActionButton = v7

    return createElement(View, v8, v9)
end)