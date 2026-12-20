-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.EmptyNotifications
-- Decompile time: 4.79 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local constants = require(StreamNotifications.constants)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function()
    -- Line: 15
    -- upvalues: useStyle (val), useTokens (val), normalizeFontFace (val), useLocalization (val), constants (val)
    -- upvalues: React (val), FFlagLuaAppAddTestIdsForArrow (val)
    local v1 = useStyle()
    local v2 = useTokens()
    local v3 = normalizeFontFace(v2.Typography.TitleLarge.Font)
    local FontSize = v2.Typography.TitleLarge.FontSize
    local v4 = useLocalization({emptyText = constants.Text.EmptyKey})
    local createElement = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, constants.DefaultPadding),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {
        Text = v4 and v4.emptyText,
        LayoutOrder = 2,
        FontFace = v3,
        TextSize = FontSize,
        BackgroundTransparency = 1,
        TextColor3 = v1.Theme.TextDefault.Color,
        Size = UDim2.new(1, 0, 0, constants.EmptyNotifications.LabelHeight),
    }
    local v8 = if not FFlagLuaAppAddTestIdsForArrow then nil else "data-testid=--stream-notifications-empty-text"
    v7[React.Tag] = v8
    v6[1] = createElement_3("TextLabel", v7)

    return createElement("Frame", v5, v6)
end