-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiTextAccessoryRow
-- Decompile time: 5.57 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local View = Foundation.View
local Text = Foundation.Text
local AvatarGroup = Foundation.AvatarGroup
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local u24 = React.memo(function(a1)
    -- Line: 65
    -- upvalues: React (val), AvatarGroup (val), Icon (val)
    -- types: a1: table
    local LayoutOrder = a1.LayoutOrder

    if a1.accessory.type == "AvatarGroup" then
        local accessory = a1.accessory
        return React.createElement(
            AvatarGroup,
            {
                LayoutOrder = LayoutOrder,
                avatars = accessory.avatars,
                type = accessory.groupType,
                max = accessory.max,
                backplateStyle = a1.accessory.backplateStyle,
                size = accessory.size,
                testId = ("%*--%*-avatar-group"):format(a1.testIdPrefix, a1.position),
            }
        )
    end

    if a1.accessory.type ~= "Icon" then
        return nil
    end

    local accessory_2 = a1.accessory

    return React.createElement(
        Icon,
        {
            LayoutOrder = LayoutOrder,
            name = accessory_2.name,
            variant = accessory_2.variant,
            size = accessory_2.size,
            style = accessory_2.style,
            testId = ("%*--%*-icon"):format(a1.testIdPrefix, a1.position),
        }
    )
end)

return React.memo(function(a1)
    -- Line: 96
    -- upvalues: useTokens (val), React (val), View (val), Foundation (val), u24 (val), Text (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local size = a1.size
    local position = a1.position
    local v1 = useTokens()
    local textStyle = a1.textStyle or v1.Color.Content.Emphasis
    local v2 = if not a1.fontStyle then "text-caption-large" else nil
    local v3 = if not a1.leading then 1 else 2
    local v4 = if not a1.leading then 2 else 3
    local v5 = a1.testId or "--sdui-text-accessory-row"

    return React.createElement(
        View,
        {
            tag = React.useMemo(
                function() -- Line: 114; upvalues: a1 (val)
                    return {["row align-y-center auto-xy"] = true, ["gap-small"] = not a1.gap}
                end,
                {a1.gap}
            ),
            LayoutOrder = layoutOrder,
            AnchorPoint = anchorPoint,
            Size = size,
            Position = position,
            onActivated = a1.onActivated,
            testId = v5,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        },
        {
            ListLayout = if not a1.gap then
                nil
            else
                React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, a1.gap),
                    }
                ),
            LeadingAccessory = if not a1.leading then
                nil
            else
                React.createElement(
                    u24,
                    {
                        LayoutOrder = 1,
                        position = "leading",
                        accessory = a1.leading,
                        testIdPrefix = v5,
                    }
                ),
            TextElement = if not a1.text then
                nil
            else
                React.createElement(
                    Text,
                    {
                        RichText = true,
                        Text = a1.text,
                        textStyle = textStyle,
                        fontStyle = a1.fontStyle,
                        tag = ("auto-xy %*"):format(v2 or ""),
                        LayoutOrder = v3,
                        testId = ("%*--text"):format(v5),
                    }
                ),
            TrailingAccessory = if not a1.trailing then
                nil
            else
                React.createElement(
                    u24,
                    {
                        position = "trailing",
                        accessory = a1.trailing,
                        LayoutOrder = v4,
                        testIdPrefix = v5,
                    }
                ),
        }
    )
end)