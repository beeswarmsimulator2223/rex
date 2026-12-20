-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Reply.ReplyQuote
-- Decompile time: 4.56 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local BubbleView = require(script.Parent.Parent.Bubble.BubbleView)
local Sizing = require(script.Parent.Parent.Parent.Sizing)

return {
    Bubble = function(a1)
        -- Line: 24
        -- upvalues: Sizing (val), Foundation (val), React (val), BubbleView (val)
        -- types: a1: table
        local v1 = Sizing.useSizing()
        local v2 = Foundation.Hooks.useTokens()
        local isObservingUser = a1.isObservingUser
        local reply = v1.reply
        local cornerRadius = v1.bubble.cornerRadius
        local contentMaxWidth = v1.bubble.contentMaxWidth

        return React.createElement(
            Foundation.View,
            {
                tag = {
                    ["col gap-xxsmall auto-xy padding-bottom-xxsmall"] = true,
                    ["align-x-right"] = isObservingUser,
                    ["align-x-left"] = not isObservingUser,
                },
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Label = if a1.label == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 1,
                            testId = "message-reply-label",
                            tag = Foundation.Hooks.useDefaultTags(if not isObservingUser then reply.leftLabelTag else reply.rightLabelTag, "auto-xy content-muted"),
                            Text = a1.label,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            sizeConstraint = React.useMemo(
                                function() -- Line: 39; upvalues: contentMaxWidth (val)
                                    return {
                                        MinSize = Vector2.new(0, 0),
                                        MaxSize = Vector2.new(contentMaxWidth, (1 / 0)),
                                    }
                                end,
                                {contentMaxWidth}
                            ),
                        }
                    ),
                Quote = React.createElement(
                    Foundation.View,
                    {tag = "row gap-small auto-xy", LayoutOrder = 2, testId = "message-reply-quote"},
                    {
                        Marker = React.createElement(
                            Foundation.View,
                            {
                                tag = "self-stretch radius-circle bg-shift-400",
                                testId = "message-reply-marker",
                                Size = UDim2.fromOffset(reply.markerWidth, 0),
                                LayoutOrder = if not isObservingUser then 1 else 2,
                            }
                        ),
                        Bubble = React.createElement(
                            BubbleView,
                            {
                                backgroundStyle = v2.Color.Shift.Shift_200,
                                cornerRadii = React.useMemo(
                                    function() -- Line: 36; upvalues: cornerRadius (val)
                                        return {
                                            topLeft = cornerRadius,
                                            topRight = cornerRadius,
                                            bottomLeft = cornerRadius,
                                            bottomRight = cornerRadius,
                                        }
                                    end,
                                    {cornerRadius}
                                ),
                                LayoutOrder = if not isObservingUser then 2 else 1,
                            },
                            {
                                Text = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-xy text-wrap text-align-x-left text-align-y-top content-muted",
                                        testId = "message-reply",
                                        fontStyle = reply.fontStyle,
                                        Text = a1.text,
                                        TextTruncate = Enum.TextTruncate.AtEnd,
                                        sizeConstraint = React.useMemo(
                                            function() -- Line: 45; upvalues: reply (val)
                                                return {MinSize = Vector2.new(0, 0), MaxSize = Vector2.new(reply.textMaxWidth, reply.textMaxHeight)}
                                            end,
                                            {reply.textMaxWidth, reply.textMaxHeight}
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end,
    Inline = function(a1)
        -- Line: 100
        -- upvalues: React (val), formatInlineIcon (val), Foundation (val), escapeRichText (val)
        -- types: a1: table
        return React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-caption-small text-align-x-left content-muted",
                RichText = true,
                testId = "message-reply",
                Text = React.useMemo(
                    function()
                        -- Line: 101
                        -- upvalues: a1 (val), formatInlineIcon (upval), Foundation (upval), escapeRichText (upval)
                        local v1 = string.gsub(a1.text, "%s+", " ")
                        return (("%* %*"):format(
                            formatInlineIcon(
                                Foundation.Enums.IconName.ArrowCurlToLeft,
                                {weight = "600"}
                            ),
                            (escapeRichText(v1))
                        ))
                    end,
                    {a1.text}
                ),
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end,
}