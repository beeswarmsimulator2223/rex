-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.CardContainer
-- Decompile time: 9.29 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SocialCards = require(Parent.SocialCards)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local useChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local Cards = SocialCards.Cards
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local UserPresence = (require(Parent.Foundation)).Enums.UserPresence
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 32
    -- upvalues: useLocalUserId (val), useTokens (val), useChatPagePadding (val), useChatPlacementContext (val)
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), useGetConversationFromId (val), React (val)
    -- upvalues: getOtherParticipants (val), Foundation (val), UserTile (val), LayoutMode (val), UserPresence (val)
    -- upvalues: Cards (val)
    -- types: a1: table
    local v1
    local u2 = useLocalUserId()
    local v2 = (tostring(u2)) == a1.senderTargetId
    local u10 = useTokens()
    local v3 = useChatPagePadding()
    local v4 = useChatPlacementContext()
    local v5 = nil

    if FFlagFriendsCallingClientGate_DEV then
        local u20 = useGetConversationFromId(a1.conversationId)
        local v6 = {u20, u2}
        v5 = React.useMemo(
            function() -- Line: 43; upvalues: getOtherParticipants (upval), u20 (val), u2 (val)
                return getOtherParticipants(u20, u2)
            end,
            v6
        )
    end

    local v7 = {u10}
    local v8 = React.useMemo(
        function() -- Line: 48; upvalues: u10 (val)
            return Vector2.new(u10.Size.Size_700, u10.Size.Size_700)
        end,
        v7
    )
    local Size_200 = u10.Size.Size_200
    local Center = if a1.senderTargetId then
        if not v2 then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Right
    else
        Enum.HorizontalAlignment.Center
    local createElement = React.createElement
    local View = Foundation.View
    local v9 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        testId = a1.testId,
    }
    v9.layout = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Center,
        Padding = UDim.new(0, Size_200),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    }
    v9.padding = {
        left = UDim.new(0, v3.left),
        right = UDim.new(0, v3.right),
        top = UDim.new(0, u10.Padding.XSmall),
    }
    local v10 = {
        Avatar = if not a1.senderTargetId or a1.senderTargetId == u2 then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    Size = UDim2.new(0, v8.X, 0, v8.Y),
                    LayoutOrder = if not v2 then 1 else 2,
                },
                {
                    React.createElement(
                        UserTile,
                        {
                            userId = a1.senderTargetId,
                            layoutMode = LayoutMode.compact,
                            userPresenceType = UserPresence.None,
                        }
                    ),
                }
            ),
    }

    if not a1.cards then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local View_3 = Foundation.View
        local v11 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, if not a1.senderTargetId then 0 else -(v8.X + Size_200), 0, 0),
            LayoutOrder = if not v2 then 2 else 1,
        }
        local createElement_5 = React.createElement
        local v12 = {analyticsInfo = {moduleLocation = v4.chatPlacement}}
        local v13 = if not v2 then Vector2.new(0, 0) else Vector2.new(1, 0)
        v12.anchorPoint = v13
        v13 = if not v2 then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 0)
        v12.position = v13
        v12.cards = a1.cards
        v12.conversationId = a1.conversationId
        v12.otherParticipantIds = v5
        v1 = createElement_4(View_3, v11, createElement_5(Cards, v12))
    end

    v10.Cards = v1

    return createElement(View, v9, v10)
end