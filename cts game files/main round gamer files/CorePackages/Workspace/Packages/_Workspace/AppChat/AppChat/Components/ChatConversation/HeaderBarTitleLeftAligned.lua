-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned
-- Decompile time: 4.16 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local ConversationTitleWithFacePile = require(AppChat.Components.ChatConversation.ConversationTitleWithFacePile)
local FFlagAppChatFoundationHeaderBar = require(AppChat.Flags.FFlagAppChatFoundationHeaderBar)
local useTokens = Foundation.Hooks.useTokens
local React = require(Parent.React)

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), React (val), Foundation (val), FFlagAppChatFoundationHeaderBar (val)
    -- upvalues: ConversationTitleWithFacePile (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {Size = UDim2.new(1, 0, 1, 0)}
    v2.layout = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, v1.Gap.Medium),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    local v3 = {
        LeftFrame = if not a1.renderLeft then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    ItemLineAlignment = Enum.ItemLineAlignment.Center,
                },
                React.createElement(a1.renderLeft)
            ),
    }
    local createElement_3 = React.createElement
    local View_3 = Foundation.View
    local v4 = {LayoutOrder = 2, flexItem = {FlexMode = Enum.UIFlexMode.Fill}}
    local v5 = if not FFlagAppChatFoundationHeaderBar then
        UDim2.new(1, 0, 1, 0)
    else
        UDim2.new(1, 0, 0, v1.Size.Size_1000)
    v4.Size = v5
    v3.CenterFrame = createElement_3(
        View_3,
        v4,
        {
            ConversationTitle = React.createElement(
                ConversationTitleWithFacePile,
                {
                    titleText = a1.titleText,
                    conversationId = a1.conversationId,
                    navigateToChatDetails = a1.navigateToChatDetails,
                }
            ),
        }
    )
    v3.RightFrame = if not a1.renderRight then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                LayoutOrder = 3,
                tag = if not a1.ignoreRightMargin then "padding-right-small" else nil,
                AutomaticSize = Enum.AutomaticSize.XY,
                ItemLineAlignment = Enum.ItemLineAlignment.Center,
            },
            React.createElement(a1.renderRight)
        )

    return createElement(View, v2, v3)
end