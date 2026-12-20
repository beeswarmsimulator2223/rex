-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Emoji.EmojiInline
-- Decompile time: 2.07 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local EmojiContentModel = require(script.Parent.EmojiContentModel)

require(script.Parent.EmojiTypes)

return function(a1)
    -- Line: 20
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val), Foundation (val), React (val), EmojiContentModel (val)
    -- upvalues: escapeRichText (val), SignalsReact (val)
    -- types: a1: table
    if not FFlagExpChatMessageListInlineMetrics then
        return React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left text-align-y-top",
                Text = (SignalsReact.useSignalBinding(a1.getContent)):map(EmojiContentModel.getDisplayText),
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    local FontSize = Foundation.Hooks.useTokens().Typography.HeadingSmall.FontSize
    local getContent = a1.getContent
    local getLeadingText = a1.getLeadingText
    local v1 = {getContent, getLeadingText, FontSize}
    local v2 = SignalsReact.useSignalBinding(
        (React.useMemo(
            function()
                -- Line: 27
                -- upvalues: EmojiContentModel (upval), getContent (val), getLeadingText (val), FontSize (val)
                -- upvalues: escapeRichText (upval)
                return function(a1)
                    -- Line: 28
                    -- upvalues: EmojiContentModel (upval), getContent (upval), getLeadingText (upval), FontSize (upval)
                    -- upvalues: escapeRichText (upval)
                    local v1 = EmojiContentModel.getDisplayText(getContent(a1))

                    if getLeadingText == nil then
                        return v1
                    end

                    return (("%*<font size=\"%*\">%*</font>"):format(getLeadingText(a1), FontSize, (escapeRichText(v1))))
                end
            end,
            v1
        ))
    )
    v1 = getLeadingText ~= nil

    return React.createElement(
        Foundation.Text,
        {
            tag = {
                ["size-full-0 auto-y text-wrap text-align-x-left text-align-y-top"] = true,
                ["text-heading-small"] = not v1,
            },
            Text = v2,
            RichText = v1,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end