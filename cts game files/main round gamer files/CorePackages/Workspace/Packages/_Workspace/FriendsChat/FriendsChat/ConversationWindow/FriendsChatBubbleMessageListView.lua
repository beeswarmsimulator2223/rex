-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatBubbleMessageListView
-- Decompile time: 2.48 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local MessageList = require(Parent.ChatUIPrimitives.MessageList)

return function(a1) -- Line: 33; upvalues: React (val), MessageList (val); types: a1: table
    local v1 = React.createElement(MessageList, a1.messageListProps)
    local createElement = React.createElement
    local v2 = {
        Name = "FriendsChatWindowSlot",
        LayoutOrder = a1.layoutOrder,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0),
        ZIndex = 1,
    }
    v2[React.Change.AbsoluteSize] = a1.onSlotAbsoluteSizeChanged
    v2[React.Change.AbsolutePosition] = a1.onSlotAbsolutePositionChanged
    v2[React.Event.MouseEnter] = a1.onHovered
    v2[React.Event.MouseLeave] = a1.onUnhovered
    local v3 = {
        flex = React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        ),
        padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = a1.topInset:map(function(a1) -- Line: 52; types: a1: number
                    return UDim.new(0, a1)
                end),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        Name = "FriendsChatMessageMask",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        GroupTransparency = a1.textTransparency,
        Visible = a1.messagesVisible,
        Size = UDim2.fromScale(1, 1),
    }
    v4[React.Change.AbsoluteSize] = a1.onMaskAbsoluteSizeChanged
    v4.ref = a1.maskRef
    v3.messageMask = createElement_4(
        "CanvasGroup",
        v4,
        {
            fade = React.createElement(
                "UIGradient",
                {Rotation = 90, Transparency = a1.topFade}
            ),
            messageList = if not a1.isReady then
                nil
            else
                React.createElement(
                    React.Fragment,
                    nil,
                    {[a1.conversationId] = v1}
                ),
        }
    )

    return createElement("Frame", v2, v3)
end