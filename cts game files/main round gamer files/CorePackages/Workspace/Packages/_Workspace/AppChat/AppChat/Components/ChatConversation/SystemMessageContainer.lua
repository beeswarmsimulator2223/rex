-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SystemMessageContainer
-- Decompile time: 10.02 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.SocialCards)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local memo = React.memo
local Cryo = require(Parent.Cryo)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local getFFlagDebugAppChat = require(AppChat.Flags.getFFlagDebugAppChat)
local CardContainer = require(script.Parent.CardContainer)
local SystemMessage = require(script.Parent.SystemMessage)
local GetFFlagEnableSocialCards = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatDomLocatorFoundationMigration = require(AppChat.Flags.FFlagAppChatDomLocatorFoundationMigration)
local DomLocators = require(AppChat.Utils.DomLocators)
local u55 = {text = "", parentWidth = 0, showDateTime = false}

local function getCardComponentTypes(a1) -- Line: 47
    local components
    local v1 = {}

    if not a1 then
        return v1
    end

    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        components = j.components

        if components then
            for k, n in components do
                if n.type then
                    table.insert(v1, n.type)
                end
            end
        end
    end

    return v1
end

function SystemMessageContainer(a1)
    -- Line: 67
    -- upvalues: Cryo (val), u55 (val), useStyle (val), React (val), getFFlagDebugAppChat (val)
    -- upvalues: GetFFlagEnableSocialCards (val), FFlagDebugAppChatEnableDomLocators (val), getCardComponentTypes (val)
    -- upvalues: DomLocators (val), CardContainer (val), FFlagAppChatDomLocatorFoundationMigration (val)
    -- upvalues: Foundation (val), SystemMessage (val)
    -- types: a1: table
    local v1, v2
    local v3 = Cryo.Dictionary.join(u55, a1)
    local v4 = useStyle()
    local v5, u13 = React.useState(false)
    local v6 = {u13}
    local v7 = React.useCallback(
        function() -- Line: 72; upvalues: getFFlagDebugAppChat (upval), u13 (val)
            if getFFlagDebugAppChat() then
                u13(function(a1) -- Line: 74
                    return not a1
                end)
            end
        end,
        v6
    )

    if GetFFlagEnableSocialCards() and v3.cards then
        local v8 = nil

        if FFlagDebugAppChatEnableDomLocators then
            v6 = getCardComponentTypes(v3.cards)

            if #v6 > 0 then
                v8 = DomLocators.chatConversationSystemMessageCard(v6)
            end
        end

        return React.createElement(
            CardContainer,
            {
                cards = v3.cards,
                senderTargetId = v3.senderTargetId,
                conversationId = v3.conversationId,
                testId = v8,
            }
        )
    end

    if FFlagAppChatDomLocatorFoundationMigration then
        local createElement_2 = React.createElement
        local View = Foundation.View
        v1 = {
            tag = "col size-full-0 auto-y align-x-center",
            onActivated = if not getFFlagDebugAppChat() then nil else v7,
            testId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                DomLocators.chatConversationSystemMessage(v3.text),
        }
        v2 = {}
        local showDateTime = v3.showDateTime
            and React.createElement(
                SystemMessage,
                {LayoutOrder = 1, maxWidth = 1000, Text = v3.sent:GetLongRelativeTime()}
            )
        v2.DateTime = showDateTime
        v2.SystemMessage = React.createElement(
            SystemMessage,
            {LayoutOrder = 2, Text = v3.text, maxWidth = v3.parentWidth * 0.75}
        )
        v2.Notice = v5
            and React.createElement(
                Foundation.Text,
                {tag = "auto-xy text-body-small", LayoutOrder = 3, Text = v3.messageId}
            )
        v2.debug = v3.debugElement or nil

        return createElement_2(View, v1, v2)
    end

    local createElement_6 = React.createElement
    v6 = if not getFFlagDebugAppChat() then "Frame" else "TextButton"
    v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Text = if not getFFlagDebugAppChat() then nil else "",
    }
    local Activated = React.Event.Activated
    v1[Activated] = if not getFFlagDebugAppChat() then nil else v7
    v2 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local showDateTime_2 = v3.showDateTime
        and React.createElement(
            SystemMessage,
            {LayoutOrder = 1, maxWidth = 1000, Text = v3.sent:GetLongRelativeTime()}
        )
    v2.DateTime = showDateTime_2
    v2.SystemMessage = React.createElement(
        SystemMessage,
        {LayoutOrder = 2, Text = v3.text, maxWidth = v3.parentWidth * 0.75}
    )
    v2.Notice = v5
        and React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = v3.messageId,
                TextColor3 = v4.Theme.UIDefault.Color,
                TextTransparency = v4.Theme.UIDefault.Transparency,
                TextXAlignment = Enum.TextXAlignment.Center,
            }
        )
    v2.debug = v3.debugElement or nil

    return createElement_6(v6, v1, v2)
end

return memo(SystemMessageContainer)