-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.SearchLoading
-- Decompile time: 4.22 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local FFlagAppChatExtendConversationListRowDividers = require(AppChat.Flags.FFlagAppChatExtendConversationListRowDividers)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local u34 = UDim2.fromOffset(94, 12)
local u38 = UDim2.fromOffset(169, 12)

return function(a1)
    -- Line: 27
    -- upvalues: useChatPagePadding (val), useTokens (val), React (val), View (val)
    -- upvalues: FFlagAppChatExtendConversationListRowDividers (val), Skeleton (val), Radius (val), u34 (val), u38 (val)
    -- upvalues: FFlagAppChatRemoveConversationListDivider (val), Foundation (val)
    -- types: a1: table
    local createElement, createElement_3, v1, v2, v3, v4
    local v5 = useChatPagePadding()
    local v6 = useTokens()
    local v7 = {}

    for i = 1, 3 do
        v4 = ("PlaceholderRow%*"):format(i)
        createElement = React.createElement
        v1 = {
            tag = "row align-y-center gap-small",
            Size = UDim2.new(1, 0, 0, a1.entryHeight),
            LayoutOrder = i,
        }
        v1.padding = {
            left = UDim.new(0, v5.left),
            right = if not FFlagAppChatExtendConversationListRowDividers then
                UDim.new(0, v5.right)
            else
                nil,
        }
        v2 = {
            Avatar = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(v6.Size.Size_1000, v6.Size.Size_1000),
                    radius = Radius.Circle,
                }
            ),
        }
        createElement_3 = React.createElement
        v3 = {
            Lines = React.createElement(
                View,
                {
                    tag = "col align-y-center fill gap-small size-full-0",
                    LayoutOrder = 1,
                    padding = if not FFlagAppChatExtendConversationListRowDividers then
                        nil
                    else
                        {right = UDim.new(0, v5.right)},
                },
                {
                    Title = React.createElement(
                        Skeleton,
                        {LayoutOrder = 1, Size = u34}
                    ),
                    Subtitle = React.createElement(
                        Skeleton,
                        {LayoutOrder = 2, Size = u38}
                    ),
                }
            ),
        }
        v3.Divider = if i >= 3 or FFlagAppChatRemoveConversationListDivider then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full-0 auto-y", LayoutOrder = 2},
                {Line = React.createElement(Foundation.Divider)}
            )
        v2.Body = createElement_3(
            View,
            {tag = "col fill size-0-full", LayoutOrder = 2},
            v3
        )
        v7[v4] = (createElement(View, v1, v2))
    end

    return React.createElement(
        View,
        {tag = "col size-full", padding = {top = UDim.new(0, a1.topPadding or 0)}},
        {
            ChatLoadingFrame = React.createElement(
                View,
                {tag = "col size-full-0 auto-y"},
                v7
            ),
        }
    )
end