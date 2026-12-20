-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLoading.ChatLoadingContainer
-- Decompile time: 3.53 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local ChatLoadingIndicator = require(script.Parent.ChatLoadingIndicator)
local FFlagAppIaScrollAway = require(Parent.SharedFlags).FFlagAppIaScrollAway
local v1 = Roact.PureComponent:extend("ChatLoadingContainer")
v1.defaultProps = {
    topBarHeight = 0,
    cellHeight = 64,
    cellWidth = 375,
    topPadding = if not FFlagAppIaScrollAway then nil else 0,
}

function v1.render(a1)
    -- Line: 20
    -- upvalues: withStyle (val), Roact (val), FFlagAppIaScrollAway (val), ChatLoadingIndicator (val)
    local pageBackgroundTransparency = a1.props.pageBackgroundTransparency
    return withStyle(function(a1_2)
        -- Line: 22
        -- upvalues: Roact (upval), pageBackgroundTransparency (val), FFlagAppIaScrollAway (upval), a1 (val)
        -- upvalues: ChatLoadingIndicator (upval)
        local createElement = Roact.createElement
        local v1 = {
            Name = "ChatLoadingContainer",
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
        }
        v1.BackgroundTransparency = if pageBackgroundTransparency == nil then
            a1_2.Tokens.Color.None.Transparency
        else
            pageBackgroundTransparency
        local v2 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
        }
        v2.UIPadding = if not FFlagAppIaScrollAway or not (0 < a1.props.topPadding) then
            nil
        else
            Roact.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, a1.props.topPadding)}
            )
        v2.ChatLoadingFrame = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 1, 0)},
            {
                ChatLoadingIndicator = Roact.createElement(
                    ChatLoadingIndicator,
                    {
                        cellHeight = a1.props.cellHeight,
                        cellWidth = a1.props.cellWidth,
                        pageBackgroundTransparency = pageBackgroundTransparency,
                    }
                ),
            }
        )

        return createElement("Frame", v1, v2)
    end)
end

return v1