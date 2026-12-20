-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.MessageBubbleItem
-- Decompile time: 6.99 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local createNextOrder = require(Parent.ReactUtils).createNextOrder
require(script.Parent.Parent.groupMessages)

local FFlagExpChatMessageAvatarAdornment = require(ChatUIPrimitives.Flags.FFlagExpChatMessageAvatarAdornment)
local MessageAvatar = require(script.Parent.Parent.Parent.Adornments.MessageAvatar)
local BubbleAvatar = require(script.Parent.BubbleAvatar)
local Sizing = require(script.Parent.Parent.Parent.Sizing)
local BubbleStyleContext = require(script.Parent.BubbleStyleContext)
local BubbleUsername = require(script.Parent.BubbleUsername)
local BubbleView = require(script.Parent.BubbleView)
local ReplyQuote = require(script.Parent.Parent.Reply.ReplyQuote)
local getBubbleTone = require(script.Parent.getBubbleTone)
local useMessageBubbleViewModel = require(script.Parent.useMessageBubbleViewModel)
local useFinishMessageRenderIntervals = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervals = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervals = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local withMessageContent = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local PlainTextContentModel = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextBubble = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextBubble)
local PresetContentModel = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local PresetBubble = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetBubble)
local EmojiContentModel = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local EmojiBubble = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiBubble)
local u169 = {}
u169.plainText = withMessageContent(PlainTextBubble, PlainTextContentModel.getDetail)
u169.preset = withMessageContent(PresetBubble, PresetContentModel.getDetail)
u169.emoji = withMessageContent(EmojiBubble, EmojiContentModel.getDetail)

return function(a1)
    -- Line: 46
    -- upvalues: useMessageBubbleViewModel (val), FFlagExpChatMessageListFinishIntervals (val), React (val)
    -- upvalues: MessageRenderedContext (val), FFlagExpChatMessageListScrollParity (val)
    -- upvalues: useFinishMessageRenderIntervals (val), Foundation (val), Sizing (val), createNextOrder (val)
    -- upvalues: getBubbleTone (val), u169 (val), ReplyQuote (val), BubbleUsername (val), BubbleView (val)
    -- upvalues: FFlagExpChatMessageAvatarAdornment (val), MessageAvatar (val), BubbleAvatar (val)
    -- upvalues: BubbleStyleContext (val), FinishMessageRenderIntervals (val)
    -- types: a1: table
    local v1, v2
    local u3 = useMessageBubbleViewModel(a1.itemSignal)
    local v3 = if not FFlagExpChatMessageListFinishIntervals then
        nil
    else
        React.useContext(MessageRenderedContext)

    if FFlagExpChatMessageListScrollParity and not FFlagExpChatMessageListFinishIntervals then
        useFinishMessageRenderIntervals(a1.itemSignal)
    end

    local u19 = Foundation.Hooks.useTokens()
    local v4 = Sizing.useSizing()
    local v5 = v4.density == "compact"
    local v6 = createNextOrder()
    local u33 = u3.deliveryState == "sending"
    local useMemo = React.useMemo
    local v7 = {u3.isObservingUser, u19, u33}
    local v8 = useMemo(
        function() -- Line: 59; upvalues: getBubbleTone (upval), u3 (val), u19 (val), u33 (val)
            local v1 = getBubbleTone(u3.isObservingUser, u19, u33)
            return {backgroundStyle = v1.backgroundStyle, style = {textStyle = v1.textStyle}}
        end,
        v7
    )
    local v9 = {}

    for i, j in u3.contents do
        v1 = u169[j.kind]

        if v1 then
            v2 = "content" .. i
            v9[v2] = (React.createElement(
                v1,
                {
                    getContent = j.getContent,
                    getMessageId = u3.getMessageId,
                    LayoutOrder = i,
                }
            ))
        end
    end

    v7 = u3.alignment == "right"
    local isFirst = u3.groupPosition.isFirst
    local v10 = createNextOrder()
    local v11 = {}

    if u3.replyText ~= nil then
        v11.Reply = React.createElement(
            ReplyQuote.Bubble,
            {
                text = u3.replyText,
                label = u3.replyLabel,
                isObservingUser = u3.isObservingUser,
                LayoutOrder = v10(),
            }
        )
    end

    if u3.showUsername then
        v11.Username = React.createElement(
            BubbleUsername,
            {testId = "bubble-username", getIdentity = u3.getIdentity, LayoutOrder = v10()}
        )
    end

    v11.Bubble = React.createElement(
        BubbleView,
        {
            testId = "message-bubble",
            backgroundStyle = v8.backgroundStyle,
            cornerRadii = u3.cornerRadii,
            LayoutOrder = v10(),
        },
        v9
    )
    local v12 = {}

    if not u3.isObservingUser then
        if not FFlagExpChatMessageAvatarAdornment then
            v12.Avatar = React.createElement(
                BubbleAvatar,
                {
                    testId = "bubble-avatar",
                    getIdentity = u3.getIdentity,
                    visible = u3.showAvatar,
                    LayoutOrder = v6(),
                }
            )
        else
            v12.Avatar = React.createElement(
                MessageAvatar,
                {
                    testId = "bubble-avatar",
                    getIdentity = u3.getIdentity,
                    visible = u3.showAvatar,
                    sizeTag = v4.avatar.tag,
                    LayoutOrder = v6(),
                }
            )
        end
    end

    v12.Stack = React.createElement(
        Foundation.View,
        {
            tag = {
                ["col align-x-right gap-xxsmall auto-xy"] = v7,
                ["col align-x-left gap-xxsmall auto-xy"] = not v7,
            },
            LayoutOrder = v6(),
        },
        v11
    )
    local createElement_7 = React.createElement
    local Provider = BubbleStyleContext.Context.Provider
    local v13 = {value = v8.style}
    local v14 = {
        Row = React.createElement(
            Foundation.View,
            {
                testId = "message-bubble-row",
                tag = {
                    ["size-full-0 auto-y"] = true,
                    ["col align-x-right"] = v7,
                    ["row align-x-left align-y-bottom"] = not v7,
                    ["gap-xsmall"] = not v7 and not v5,
                    ["gap-xxsmall"] = not v7 and v5,
                    ["padding-top-small"] = isFirst,
                    ["padding-top-xxsmall"] = not isFirst,
                },
            },
            v12
        ),
    }
    v14.Finish = if not FFlagExpChatMessageListFinishIntervals then
        nil
    else
        if FFlagExpChatMessageListScrollParity then
            React.createElement(
                FinishMessageRenderIntervals,
                {itemSignal = a1.itemSignal}
            )
        else
            if v3 == nil then
                nil
            else
                React.createElement(
                    FinishMessageRenderIntervals,
                    {itemSignal = a1.itemSignal}
                )

    return createElement_7(Provider, v13, v14)
end