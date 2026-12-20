-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.MessageListV2View
-- Decompile time: 2.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)
local ConversationMessageSkeletonList = require(AppChat.Components.ChatConversation.ConversationMessageSkeletonList)
local MessageListContext = require(script.Parent.MessageListContext)

local function renderLoading(a1)
    -- Line: 20
    -- upvalues: React (val), ConversationMessageSkeletonList (val)
    -- types: a1: boolean
    if a1 then
        return React.createElement(
            ConversationMessageSkeletonList,
            {size = UDim2.fromScale(1, 1)}
        )
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: React (val), MessageListContext (val), ConversationMessageSkeletonList (val), Foundation (val)
    -- upvalues: ViewRecycler (val)
    -- types: a1: table
    local v1
    local createElement = React.createElement
    local Provider = MessageListContext.Provider
    local v2 = {value = a1.contextValue}
    local v3 = {}

    if not a1.isLoading then
        v1 = React.createElement(
            Foundation.View,
            {Size = UDim2.fromScale(1, 1)},
            {
                List = React.createElement(ViewRecycler.VirtualList, a1.listProps),
                Loading = if a1.isListVisible or not a1.showLoadingSkeleton then
                    nil
                else
                    React.createElement(
                        ConversationMessageSkeletonList,
                        {size = UDim2.fromScale(1, 1)}
                    ),
            }
        )
    else
        v1 = if not a1.showLoadingSkeleton then
            nil
        else
            React.createElement(
                ConversationMessageSkeletonList,
                {size = UDim2.fromScale(1, 1)}
            )
    end

    v3.Content = v1

    return createElement(Provider, v2, v3)
end)