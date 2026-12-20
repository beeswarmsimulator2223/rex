-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.PlainTextRephraseToggle
-- Decompile time: 5.82 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local useInExperienceLocalization = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)

require(script.Parent.PlainTextTypes)

local u33 = Signals.createSignal(nil)

return function(a1)
    -- Line: 27
    -- upvalues: Foundation (val), useInExperienceLocalization (val), React (val), SignalsReact (val), u33 (val)
    -- upvalues: Signals (val), escapeRichText (val)
    -- types: a1: table
    local v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local v4 = useInExperienceLocalization()
    local v5, u11 = React.useState(false)
    local v6 = {(SignalsReact.useSignalState(a1.getMessageId or u33))}

    React.useEffect(
        function() -- Line: 35; upvalues: u11 (val)
            u11(false)
        end,
        v6
    )

    local useMemo = React.useMemo
    v6 = {a1.getContent}
    local v7 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 39; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 40; upvalues: a1 (upval)
                    return a1.getContent(a1_2).wasRewritten == true
                end)
            end,
            v6
        ))
    )
    local useMemo_2 = React.useMemo
    local v8 = {a1.getContent}
    local v9 = SignalsReact.useSignalState(
        (useMemo_2(
            function() -- Line: 46; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 47; upvalues: a1 (upval)
                    local originalText = a1.getContent(a1_2).originalText

                    if originalText ~= nil and originalText.text ~= "" then
                        return originalText.text
                    end

                    return nil
                end)
            end,
            v8
        ))
    )
    v8 = React.useCallback(
        function() -- Line: 57; upvalues: u11 (val)
            u11(function(a1) -- Line: 58; types: a1: boolean
                return not a1
            end)
        end,
        {}
    )

    if not v7 then
        return nil
    end

    local ChevronLargeUp = if not v5 then
        Foundation.Enums.IconName.ChevronLargeDown
    else
        Foundation.Enums.IconName.ChevronLargeUp
    local v10 = if not (a1.sizeConstraint ~= nil) then
        "col gap-xsmall size-full-0 auto-y"
    else
        "col gap-xsmall auto-xy"
    local v11 = if not v1 then
        "col gap-xxsmall size-full-0 auto-y padding-small radius-medium"
    else
        "col gap-xxsmall auto-xy padding-small radius-medium"
    local v12 = if not v1 then
        "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-muted"
    else
        "auto-xy text-caption-medium text-wrap text-align-x-left content-muted"
    local createElement = React.createElement
    local View = Foundation.View
    local v13 = {testId = "plain-text-rephrase-toggle", tag = v10, LayoutOrder = a1.LayoutOrder}
    local v14 = {
        ToggleRow = React.createElement(
            Foundation.View,
            {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1},
            {
                Label = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-caption-small text-align-x-left content-muted",
                        LayoutOrder = 1,
                        Text = ("(%*)"):format((v4("CoreScripts.TextChat.ChatWindow.RephrasedLabel"))),
                    }
                ),
                Caret = React.createElement(
                    Foundation.IconButton,
                    {
                        isCircular = true,
                        testId = "rephrase-caret",
                        LayoutOrder = 2,
                        icon = ChevronLargeUp,
                        variant = Foundation.Enums.ButtonVariant.Utility,
                        size = Foundation.Enums.InputSize.XSmall,
                        onActivated = v8,
                    }
                ),
            }
        ),
    }

    if not v5 then
        v2 = nil
    else
        v2 = React.createElement(
            Foundation.View,
            {
                testId = "rephrase-dropdown",
                LayoutOrder = 2,
                tag = v11,
                backgroundStyle = {Transparency = 0.7, Color3 = v3.Color.Common.Scrim.Color3},
            },
            {
                Original = if v9 == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            RichText = true,
                            LayoutOrder = 1,
                            tag = v12,
                            Text = ("<s>%*</s>"):format((escapeRichText(v9))),
                            sizeConstraint = a1.sizeConstraint,
                        }
                    ),
                Explanation = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 2,
                        tag = v12,
                        Text = v4("CoreScripts.TextChat.ChatWindow.RephrasedReason.Description"),
                        sizeConstraint = a1.sizeConstraint,
                    }
                ),
            }
        )
    end

    v14.Dropdown = v2

    return createElement(View, v13, v14)
end