-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.MessageDiscussionItem
-- Decompile time: 2.43 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local createNextOrder = require(Parent.ReactUtils).createNextOrder
require(script.Parent.Parent.groupMessages)

local Sizing = require(script.Parent.Parent.Parent.Sizing)
local MessageAvatar = require(script.Parent.Parent.Parent.Adornments.MessageAvatar)
local DiscussionTopLine = require(script.Parent.DiscussionTopLine)
local useMessageDiscussionViewModel = require(script.Parent.useMessageDiscussionViewModel)
local withMessageContent = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local PlainTextContentModel = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextInline = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextInline)
local EmojiContentModel = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local EmojiInline = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiInline)
local u94 = {}
u94.plainText = withMessageContent(PlainTextInline, PlainTextContentModel.getDetail)
u94.emoji = withMessageContent(EmojiInline, EmojiContentModel.getDetail)

return function(a1)
    -- Line: 31
    -- upvalues: useMessageDiscussionViewModel (val), Sizing (val), createNextOrder (val), React (val)
    -- upvalues: DiscussionTopLine (val), u94 (val), Foundation (val), MessageAvatar (val)
    -- types: a1: table
    local v1, v2
    local v3 = useMessageDiscussionViewModel(a1.itemSignal)
    local discussion = Sizing.useSizing().discussion
    local v4 = createNextOrder()
    local v5 = createNextOrder()
    local v6 = {}

    if v3.showIdentity then
        v6.TopLine = React.createElement(
            DiscussionTopLine,
            {
                testId = "discussion-top-line",
                getIdentity = v3.getIdentity,
                getSentAtUnixMilliseconds = v3.getSentAtUnixMilliseconds,
                tag = discussion.topLineTag,
                nameTag = discussion.nameTag,
                timestampTag = discussion.timestampTag,
                LayoutOrder = v5(),
            }
        )
    end

    for i, j in v3.contents do
        v1 = u94[j.kind]

        if v1 then
            v2 = "content" .. i
            v6[v2] = (React.createElement(
                v1,
                {
                    getContent = j.getContent,
                    getMessageId = v3.getMessageId,
                    LayoutOrder = v5(),
                }
            ))
        end
    end

    local createElement_2 = React.createElement
    local View = Foundation.View
    local v7 = {testId = "message-discussion-row"}
    local headRowTag = if not v3.showIdentity then
        discussion.continuationRowTag
    else
        discussion.headRowTag
    v7.tag = headRowTag

    return createElement_2(
        View,
        v7,
        {
            Avatar = React.createElement(
                MessageAvatar,
                {
                    testId = "discussion-avatar",
                    getIdentity = v3.getIdentity,
                    visible = v3.showIdentity,
                    sizeTag = discussion.avatarTag,
                    gutterTag = discussion.gutterTag,
                    LayoutOrder = v4(),
                }
            ),
            Column = React.createElement(
                Foundation.View,
                {tag = discussion.columnTag, LayoutOrder = v4()},
                v6
            ),
        }
    )
end