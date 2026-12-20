-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Inline.MessageInlineItem
-- Decompile time: 9.27 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local createNextOrder = require(Parent.ReactUtils).createNextOrder

require(script.Parent.Parent.groupMessages)

local IdentityInline = require(script.Parent.Parent.Parent.Identity.IdentityInline)
local formatIdentityInlinePrefix = require(script.Parent.Parent.Parent.Identity.formatIdentityInlinePrefix)
local getBadgeTextStyle = require(script.Parent.Parent.Parent.Identity.getBadgeTextStyle)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local InlineAvatarsContext = require(script.Parent.Parent.InlineAvatarsContext)
local MessageInlineItemMetrics = require(script.Parent.MessageInlineItemMetrics)

require(script.Parent.Parent.Parent.Types)

local ReplyQuote = require(script.Parent.Parent.Reply.ReplyQuote)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local useMessageInlineViewModel = require(script.Parent.useMessageInlineViewModel)
local useFinishMessageRenderIntervals = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervals = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervals = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local withMessageContent = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local PlainTextContentModel = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextInline = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextInline)
local PresetContentModel = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local PresetInline = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetInline)
local EmojiContentModel = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local EmojiInline = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiInline)
local u178 = {plainText = true, preset = true, emoji = true}
local u179 = {}
u179.plainText = withMessageContent(PlainTextInline, PlainTextContentModel.getDetail)
u179.preset = withMessageContent(PresetInline, PresetContentModel.getDetail)
u179.emoji = withMessageContent(EmojiInline, EmojiContentModel.getDetail)

return function(a1)
    -- Line: 56
    -- upvalues: useMessageInlineViewModel (val), FFlagExpChatMessageListFinishIntervals (val), React (val)
    -- upvalues: MessageRenderedContext (val), FFlagExpChatMessageListScrollParity (val)
    -- upvalues: useFinishMessageRenderIntervals (val), createNextOrder (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val), Foundation (val), InlineAvatarsContext (val), u178 (val)
    -- upvalues: MessageInlineItemMetrics (val), FFlagExpChatTextChannelWindowPlayerRoles (val), getBadgeTextStyle (val)
    -- upvalues: formatIdentityInlinePrefix (val), SignalsReact (val), u179 (val), IdentityInline (val)
    -- upvalues: ReplyQuote (val), FinishMessageRenderIntervals (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = useMessageInlineViewModel(a1.itemSignal)
    local v7 = if not FFlagExpChatMessageListFinishIntervals then
        nil
    else
        React.useContext(MessageRenderedContext)

    if FFlagExpChatMessageListScrollParity and not FFlagExpChatMessageListFinishIntervals then
        useFinishMessageRenderIntervals(a1.itemSignal)
    end

    local v8 = createNextOrder()
    local v9 = nil
    local v10 = 0
    local v11 = nil
    local v12 = nil

    if FFlagExpChatMessageListInlineMetrics then
        local u84
        local u27 = Foundation.Hooks.useTokens()
        local u31 = React.useContext(InlineAvatarsContext)
        v9 = u31
        v1 = v6.contents[1]
        local hasIdentity = v6.hasIdentity

        if hasIdentity then
            hasIdentity = false

            if v1 ~= nil then
                hasIdentity = u178[v1.kind] == true
            end
        end

        local u46 = hasIdentity
        local Size_500 = u27.Size.Size_500
        v2 = if v1 == nil or v1.kind ~= "emoji" then
            0
        else
            math.max(0, u27.Typography.HeadingSmall.FontSize - u27.Typography.BodyLarge.FontSize)
        v10 = (MessageInlineItemMetrics.MIN_HEIGHT - Size_500) / 2 + v2
        local getIdentity = v6.getIdentity

        if not FFlagExpChatTextChannelWindowPlayerRoles then
            u84 = nil
        else
            local v13 = {u27}
            u84 = React.useMemo(
                function() -- Line: 87; upvalues: u27 (val), getBadgeTextStyle (upval)
                    return {
                        fontSize = u27.Typography.CaptionMedium.FontSize,
                        getTextColor = function(a1)
                            -- Line: 90
                            -- upvalues: getBadgeTextStyle (upval), u27 (upval)
                            -- types: a1: userdata
                            local Color3 = getBadgeTextStyle(a1, u27).Color3

                            if Color3 ~= nil then
                                return Color3
                            end

                            return a1
                        end,
                    }
                end,
                v13
            )
        end

        local v14 = {u46, u31, Size_500, getIdentity, u84}
        v11 = React.useMemo(
            function()
                -- Line: 97
                -- upvalues: u46 (val), u31 (val), Size_500 (val), formatIdentityInlinePrefix (upval), getIdentity (val)
                -- upvalues: u84 (val)
                if not u46 then
                    return nil
                end

                local u4 = if not u31 then nil else Size_500

                return function(a1)
                    -- Line: 102
                    -- upvalues: formatIdentityInlinePrefix (upval), getIdentity (upval), u4 (val), u84 (upval)
                    return formatIdentityInlinePrefix(getIdentity(a1), u4, u84)
                end
            end,
            v14
        )
        local u109 = SignalsReact.useSignalBinding(getIdentity)
        local v15 = {u109}
        v12 = React.useMemo(
            function() -- Line: 107; upvalues: u109 (val)
                return u109:map(function(a1) -- Line: 108
                    if a1 and a1.avatarContent then
                        return a1.avatarContent
                    end

                    return ""
                end)
            end,
            v15
        )
    end

    local v16 = {}
    v1 = nil
    local v17 = nil
    local v18 = a1

    for i, j in v6.contents, v1, v17 do
        v3 = u179[j.kind]

        if v3 then
            v4 = "content" .. i
            v16[v4] = (React.createElement(
                v3,
                {
                    getContent = j.getContent,
                    getMessageId = v6.getMessageId,
                    LayoutOrder = i,
                    getLeadingText = if i ~= 1 then nil else v11,
                }
            ))
        end
    end

    local v19 = {}

    if not FFlagExpChatMessageListInlineMetrics or true then
        if v6.hasIdentity then
            v19.Identity = React.createElement(
                IdentityInline,
                {getIdentity = v6.getIdentity, showAvatar = v9, LayoutOrder = v8()}
            )
        end

        v19.Message = React.createElement(
            Foundation.View,
            {tag = "col grow size-0 auto-y", LayoutOrder = v8()},
            v16
        )
    else
        v19.Message = React.createElement(
            Foundation.View,
            {tag = "col size-full-0 auto-y"},
            v16
        )

        if v9 then
            v19.Avatar = React.createElement(
                Foundation.Image,
                {
                    tag = "size-500-500 stroke-standard stroke-default radius-circle",
                    testId = "identity-inline-avatar",
                    ZIndex = 2,
                    Image = v12,
                    Position = UDim2.fromOffset(0, v10),
                }
            )
        end
    end

    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    v2 = {}
    v2.Reply = if v6.replyText == nil then
        nil
    else
        React.createElement(
            ReplyQuote.Inline,
            {LayoutOrder = 1, text = v6.replyText}
        )
    v2.Row = React.createElement(
        Foundation.View,
        {
            LayoutOrder = 2,
            tag = {
                ["size-full-0 auto-y"] = true,
                ["row align-x-left gap-xsmall"] = not (FFlagExpChatMessageListInlineMetrics and v5),
            },
        },
        v19
    )
    v2.Finish = if not FFlagExpChatMessageListFinishIntervals then
        nil
    else
        if FFlagExpChatMessageListScrollParity then
            React.createElement(
                FinishMessageRenderIntervals,
                {itemSignal = v18.itemSignal}
            )
        else
            if v7 == nil then
                nil
            else
                React.createElement(
                    FinishMessageRenderIntervals,
                    {itemSignal = v18.itemSignal}
                )

    return createElement_4(
        View_2,
        {tag = "col size-full-0 auto-y"},
        v2
    )
end