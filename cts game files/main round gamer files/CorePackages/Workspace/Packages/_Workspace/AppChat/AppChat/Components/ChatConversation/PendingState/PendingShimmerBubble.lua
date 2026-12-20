-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PendingState.PendingShimmerBubble
-- Decompile time: 7.11 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local useStyle = UIBlox.Core.Style.useStyle
local u26 = {
    addTopPadding = false,
    addBottomPadding = false,
    backgroundTransparency = 0.4,
    heightFactor = 1,
    isIncoming = false,
    showAvatarCircle = false,
    widthPercentage = 0.5,
}

return function(a1)
    -- Line: 39
    -- upvalues: Cryo (val), u26 (val), useStyle (val), useChatPagePadding (val), React (val)
    -- types: a1: table
    local v1
    local v2 = Cryo.Dictionary.join(u26, a1)
    local v3 = useStyle()
    local v4 = v2.style or v3
    local Size_600 = if not v2.addBottomPadding then
        v4.Tokens.Size.Size_100
    else
        v4.Tokens.Size.Size_600
    local Size_900 = v4.Tokens.Size.Size_900
    local Color = v4.Theme.UIDefault.Color
    local v5 = useChatPagePadding()
    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = if not v2.isIncoming then
                    Enum.HorizontalAlignment.Right
                else
                    Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                Padding = UDim.new(0, v4.Tokens.Size.Size_100),
            }
        ),
    }
    v7.ContentPadding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, v5.left),
            PaddingRight = UDim.new(0, v5.right),
            PaddingBottom = UDim.new(0, Size_600),
            PaddingTop = if not v2.addTopPadding then
                nil
            else
                UDim.new(0, v4.Tokens.Size.Size_600),
        }
    )

    if not v2.isIncoming then
        v1 = nil
    else
        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(0, Size_900, 0, Size_900),
            },
            {
                AvatarCircleShimmer = if not v2.showAvatarCircle then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            BackgroundTransparency = v2.backgroundTransparency,
                            BackgroundColor3 = Color,
                            Size = UDim2.new(1, 0, 1, 0),
                        },
                        {
                            UICorner = React.createElement(
                                "UICorner",
                                {
                                    CornerRadius = UDim.new(1, v4.Tokens.Radius.Circle),
                                }
                            ),
                        }
                    ),
            }
        )
    end

    v7.IncomingFrame = v1
    v7.ShimmerBubble = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            BackgroundTransparency = v2.backgroundTransparency,
            BackgroundColor3 = Color,
            Size = UDim2.new(v2.widthPercentage, 0, 0, v2.heightFactor * v4.Tokens.Size.Size_500 + v4.Tokens.Size.Size_400),
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v4.Tokens.Size.Size_300)}
            ),
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(800 * v2.widthPercentage, 1000)}
            ),
        }
    )

    return createElement("Frame", v6, v7)
end