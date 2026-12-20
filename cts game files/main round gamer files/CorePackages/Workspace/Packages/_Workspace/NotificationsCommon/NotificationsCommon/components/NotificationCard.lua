-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.NotificationCard
-- Decompile time: 4.52 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local context = Parent.context
local dependencies = require(Parent.dependencies)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local NotificationContentFrame = require(Parent_2.NotificationContentFrame)
local useStyle = UIBlox.Core.Style.useStyle
local constants = require(Parent.constants)
local useNotificationCardData = require(context.useNotificationCardData)
local DefaultCardPadding = constants.Padding.DefaultCardPadding
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultCardCornerRadius = constants.DefaultCardCornerRadius

return function(a1)
    -- Line: 20
    -- upvalues: useNotificationCardData (val), constants (val), DefaultCardPadding (val), useStyle (val), React (val)
    -- upvalues: DefaultCardCornerRadius (val), DefaultContentPadding (val), NotificationContentFrame (val)
    -- types: a1: table
    local v1 = useNotificationCardData()
    local cardSize = v1.cardSize
    local cardTransparency = if not v1.cardTransparency then
        constants.CardTransparency.Default
    else
        v1.cardTransparency
    local cardPadding = if not cardSize then
        DefaultCardPadding
    else
        if not cardSize.cardPadding then DefaultCardPadding else cardSize.cardPadding

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundColor3 = (useStyle()).Theme.BackgroundUIDefault.Color,
            BackgroundTransparency = cardTransparency,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = DefaultCardCornerRadius}
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, DefaultContentPadding),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, cardPadding),
                    PaddingLeft = UDim.new(0, cardPadding),
                    PaddingRight = UDim.new(0, cardPadding),
                    PaddingTop = UDim.new(0, cardPadding),
                }
            ),
            NotificationContentFrame = React.createElement(NotificationContentFrame),
        }
    )
end