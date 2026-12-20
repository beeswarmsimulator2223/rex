-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Emoji.EmojiBubble
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local BubbleStyleContext = require(script.Parent.Parent.Parent.MessageList.Bubble.BubbleStyleContext)
local useBubbleTextConstraint = require(script.Parent.Parent.useBubbleTextConstraint)
local EmojiContentModel = require(script.Parent.EmojiContentModel)

require(script.Parent.EmojiTypes)

return function(a1)
    -- Line: 19
    -- upvalues: Foundation (val), BubbleStyleContext (val), SignalsReact (val), React (val)
    -- upvalues: useBubbleTextConstraint (val), EmojiContentModel (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    return React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
            Text = (SignalsReact.useSignalBinding(a1.getContent)):map(EmojiContentModel.getDisplayText),
            textStyle = (BubbleStyleContext.useBubbleStyle()).textStyle,
            fontStyle = React.useMemo(
                function() -- Line: 24; upvalues: u4 (val)
                    local HeadingSmall = u4.Typography.HeadingSmall
                    return {
                        Font = HeadingSmall.Font,
                        FontSize = HeadingSmall.FontSize,
                        LineHeight = HeadingSmall.LineHeight,
                    }
                end,
                {u4}
            ),
            sizeConstraint = useBubbleTextConstraint(),
            LayoutOrder = a1.LayoutOrder,
        }
    )
end