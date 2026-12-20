-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.PlainTextInline
-- Decompile time: 6.47 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)

require(script.Parent.PlainTextTypes)

local PlainTextRephraseToggle = require(script.Parent.PlainTextRephraseToggle)
local usePlainTextTranslation = require(script.Parent.usePlainTextTranslation)
local ControlState = Foundation.Enums.ControlState
local LanguageCharacters = Foundation.Enums.IconName.LanguageCharacters

return function(a1)
    -- Line: 28
    -- upvalues: FFlagExpChatMessageListTranslationAndRephrase (val), FFlagExpChatMessageListInlineMetrics (val)
    -- upvalues: React (val), escapeRichText (val), SignalsReact (val), Foundation (val), usePlainTextTranslation (val)
    -- upvalues: ControlState (val), formatInlineIcon (val), LanguageCharacters (val), Signals (val)
    -- upvalues: createNextOrder (val), PlainTextRephraseToggle (val)
    -- types: a1: table
    if not FFlagExpChatMessageListTranslationAndRephrase then
        if not FFlagExpChatMessageListInlineMetrics then
            return React.createElement(
                Foundation.Text,
                {
                    tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
                    Text = (SignalsReact.useSignalBinding(a1.getContent)):map(function(a1) -- Line: 55
                        return a1.displayText.text
                    end),
                    LayoutOrder = a1.LayoutOrder,
                }
            )
        end

        local getContent = a1.getContent
        local getLeadingText = a1.getLeadingText

        return React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
                Text = SignalsReact.useSignalBinding(
                    (React.useMemo(
                        function()
                            -- Line: 34
                            -- upvalues: getContent (val), getLeadingText (val), escapeRichText (upval)
                            return function(a1)
                                -- Line: 35
                                -- upvalues: getContent (upval), getLeadingText (upval), escapeRichText (upval)
                                local text = getContent(a1).displayText.text

                                if getLeadingText == nil then
                                    return text
                                end

                                return (getLeadingText(a1)) .. escapeRichText(text)
                            end
                        end,
                        {getContent, getLeadingText}
                    ))
                ),
                RichText = getLeadingText ~= nil,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    local getLeadingText_2 = a1.getLeadingText
    local u49 = usePlainTextTranslation(a1.getContent, a1.getMessageId)
    local u53, u54 = React.useState(false)
    local v1 = React.useCallback(
        function(a1) -- Line: 67; upvalues: u54 (val), ControlState (upval)
            local v1 = true

            if a1 ~= ControlState.Hover then
                v1 = a1 == ControlState.Pressed
            end

            u54(v1)
        end,
        {}
    )
    local v2 = {u53}
    local u65 = React.useMemo(
        function() -- Line: 71; upvalues: formatInlineIcon (upval), LanguageCharacters (upval), u53 (val)
            return formatInlineIcon(
                LanguageCharacters,
                {weight = if not u53 then "400" else "700"}
            )
        end,
        v2
    )
    local isOffered = true

    if getLeadingText_2 == nil then
        isOffered = u49.isOffered
    end

    local useMemo_3 = React.useMemo
    local v3 = {u49.getText, u49.isOffered, isOffered, getLeadingText_2, u65}
    local v4 = SignalsReact.useSignalBinding(
        (useMemo_3(
            function()
                -- Line: 81
                -- upvalues: u49 (val), isOffered (val), getLeadingText_2 (val), u65 (val), escapeRichText (upval)
                return function(a1)
                    -- Line: 82
                    -- upvalues: u49 (upval), isOffered (upval), getLeadingText_2 (upval), u65 (upval)
                    -- upvalues: escapeRichText (upval)
                    local v1 = u49.getText(a1)

                    if not isOffered then
                        return v1
                    end

                    return (if getLeadingText_2 == nil then "" else getLeadingText_2(a1))
                        .. (if not u49.isOffered then "" else ("%* "):format(u65))
                            .. escapeRichText(v1)
                end
            end,
            v3
        ))
    )
    local useMemo_4 = React.useMemo
    local v5 = {a1.getContent}
    local v6 = SignalsReact.useSignalState(
        (useMemo_4(
            function() -- Line: 94; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 95; upvalues: a1 (upval)
                    return a1.getContent(a1_2).wasRewritten == true
                end)
            end,
            v5
        ))
    )

    if not u49.isOffered and not v6 then
        return React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
                Text = v4,
                RichText = isOffered,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    v5 = createNextOrder()
    local v7 = v5()
    local v8 = React.createElement(
        Foundation.Text,
        {
            tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
            Text = v4,
            RichText = isOffered,
            LayoutOrder = if not u49.isOffered then v7 else nil,
        }
    )

    return React.createElement(
        Foundation.View,
        {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Body = if not u49.isOffered then
                v8
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "size-full-0 auto-y",
                        testId = "translate-toggle",
                        onActivated = u49.onToggle,
                        onStateChanged = v1,
                        LayoutOrder = v7,
                    },
                    {Text = v8}
                ),
            Rephrase = if not v6 then
                nil
            else
                React.createElement(
                    PlainTextRephraseToggle,
                    {
                        getContent = a1.getContent,
                        getMessageId = a1.getMessageId,
                        LayoutOrder = v5(),
                    }
                ),
        }
    )
end