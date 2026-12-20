-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.PlainTextBubble
-- Decompile time: 4.96 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local BubbleStyleContext = require(script.Parent.Parent.Parent.MessageList.Bubble.BubbleStyleContext)
local useBubbleTextConstraint = require(script.Parent.Parent.useBubbleTextConstraint)

require(script.Parent.PlainTextTypes)

local PlainTextRephraseToggle = require(script.Parent.PlainTextRephraseToggle)
local usePlainTextTranslation = require(script.Parent.usePlainTextTranslation)
local ControlState = Foundation.Enums.ControlState
local LanguageCharacters = Foundation.Enums.IconName.LanguageCharacters

return function(a1)
    -- Line: 28
    -- upvalues: BubbleStyleContext (val), useBubbleTextConstraint (val)
    -- upvalues: FFlagExpChatMessageListTranslationAndRephrase (val), SignalsReact (val), React (val), Foundation (val)
    -- upvalues: usePlainTextTranslation (val), ControlState (val), formatInlineIcon (val), LanguageCharacters (val)
    -- upvalues: escapeRichText (val), Signals (val), createNextOrder (val), PlainTextRephraseToggle (val)
    -- types: a1: table
    local v1, v2 = BubbleStyleContext.useBubbleFontStyle()
    local v3 = useBubbleTextConstraint()

    if not FFlagExpChatMessageListTranslationAndRephrase then
        return React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
                Text = (SignalsReact.useSignalBinding(a1.getContent)):map(function(a1) -- Line: 37
                    return a1.displayText.text
                end),
                textStyle = v1.textStyle,
                fontStyle = v2,
                sizeConstraint = v3,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    local u27 = usePlainTextTranslation(a1.getContent, a1.getMessageId)
    local u31, u32 = React.useState(false)
    local v4 = React.useCallback(
        function(a1) -- Line: 50; upvalues: u32 (val), ControlState (upval)
            local v1 = true

            if a1 ~= ControlState.Hover then
                v1 = a1 == ControlState.Pressed
            end

            u32(v1)
        end,
        {}
    )
    local v5 = {u31}
    local u43 = React.useMemo(
        function() -- Line: 54; upvalues: formatInlineIcon (upval), LanguageCharacters (upval), u31 (val)
            return formatInlineIcon(
                LanguageCharacters,
                {weight = if not u31 then "400" else "700"}
            )
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v6 = {u27.getText, u27.isOffered, u43}
    v5 = SignalsReact.useSignalBinding(
        (useMemo_2(
            function() -- Line: 60; upvalues: u27 (val), u43 (val), escapeRichText (upval)
                return function(a1) -- Line: 61; upvalues: u27 (upval), u43 (upval), escapeRichText (upval)
                    local v1 = u27.getText(a1)

                    if not u27.isOffered then
                        return v1
                    end

                    return (("%* %*"):format(u43, (escapeRichText(v1))))
                end
            end,
            v6
        ))
    )
    local useMemo_3 = React.useMemo
    local v7 = {a1.getContent}
    local v8 = SignalsReact.useSignalState(
        (useMemo_3(
            function() -- Line: 71; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 72; upvalues: a1 (upval)
                    return a1.getContent(a1_2).wasRewritten == true
                end)
            end,
            v7
        ))
    )

    if not u27.isOffered and not v8 then
        return React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
                Text = v5,
                textStyle = v1.textStyle,
                fontStyle = v2,
                sizeConstraint = v3,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    v7 = createNextOrder()
    local v9 = v7()
    local v10 = React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
            Text = v5,
            RichText = u27.isOffered,
            textStyle = v1.textStyle,
            fontStyle = v2,
            sizeConstraint = v3,
            LayoutOrder = if not u27.isOffered then v9 else nil,
        }
    )

    return React.createElement(
        Foundation.View,
        {tag = "col gap-xsmall auto-xy", LayoutOrder = a1.LayoutOrder},
        {
            Body = if not u27.isOffered then
                v10
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "auto-xy",
                        testId = "translate-toggle",
                        onActivated = u27.onToggle,
                        onStateChanged = v4,
                        LayoutOrder = v9,
                    },
                    {Text = v10}
                ),
            Rephrase = if not v8 then
                nil
            else
                React.createElement(
                    PlainTextRephraseToggle,
                    {
                        getContent = a1.getContent,
                        getMessageId = a1.getMessageId,
                        sizeConstraint = v3,
                        LayoutOrder = v7(),
                    }
                ),
        }
    )
end