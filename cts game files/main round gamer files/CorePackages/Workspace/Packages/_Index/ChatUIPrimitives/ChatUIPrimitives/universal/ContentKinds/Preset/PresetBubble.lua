-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Preset.PresetBubble
-- Decompile time: 1.91 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local BubbleStyleContext = require(script.Parent.Parent.Parent.MessageList.Bubble.BubbleStyleContext)
local useBubbleTextConstraint = require(script.Parent.Parent.useBubbleTextConstraint)

require(script.Parent.PresetTypes)

local getPresetIconRichText = require(script.Parent.getPresetIconRichText)

return function(a1)
    -- Line: 20
    -- upvalues: BubbleStyleContext (val), SignalsReact (val), useBubbleTextConstraint (val), React (val)
    -- upvalues: getPresetIconRichText (val), Foundation (val), escapeRichText (val)
    -- types: a1: table
    local v1, u4 = BubbleStyleContext.useBubbleFontStyle()
    local v2 = SignalsReact.useSignalBinding(a1.getContent)
    local v3 = useBubbleTextConstraint()
    local useMemo = React.useMemo
    local v4 = {u4.FontSize}
    local u16 = useMemo(
        function() -- Line: 26; upvalues: getPresetIconRichText (upval), u4 (val)
            return getPresetIconRichText(u4.FontSize)
        end,
        v4
    )

    return React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
            RichText = true,
            Text = v2:map(function(a1) -- Line: 32; upvalues: escapeRichText (upval), u16 (val)
                return (("%* %*"):format(escapeRichText(a1.displayText), u16))
            end),
            textStyle = v1.textStyle,
            fontStyle = u4,
            sizeConstraint = v3,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end