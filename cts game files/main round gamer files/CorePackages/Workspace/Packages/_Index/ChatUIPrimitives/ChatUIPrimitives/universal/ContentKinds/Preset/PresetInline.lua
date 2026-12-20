-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Preset.PresetInline
-- Decompile time: 2.57 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)

require(script.Parent.PresetTypes)

local getPresetIconRichText = require(script.Parent.getPresetIconRichText)

return function(a1)
    -- Line: 20
    -- upvalues: Foundation (val), React (val), getPresetIconRichText (val), FFlagExpChatMessageListInlineMetrics (val)
    -- upvalues: escapeRichText (val), SignalsReact (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    local v1 = {u4}
    local u10 = React.useMemo(
        function() -- Line: 22; upvalues: getPresetIconRichText (upval), u4 (val)
            return getPresetIconRichText(u4.Typography.BodyLarge.FontSize)
        end,
        v1
    )

    if not FFlagExpChatMessageListInlineMetrics then
        return React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
                RichText = true,
                Text = (SignalsReact.useSignalBinding(a1.getContent)):map(function(a1)
                    -- Line: 49
                    -- upvalues: escapeRichText (upval), u10 (val)
                    return (("%* %*"):format(escapeRichText(a1.displayText), u10))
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
            RichText = true,
            Text = SignalsReact.useSignalBinding(
                (React.useMemo(
                    function()
                        -- Line: 28
                        -- upvalues: escapeRichText (upval), getContent (val), u10 (val), getLeadingText (val)
                        return function(a1)
                            -- Line: 29
                            -- upvalues: escapeRichText (upval), getContent (upval), u10 (upval), getLeadingText (upval)
                            local v1 = ("%* %*"):format(escapeRichText(getContent(a1).displayText), u10)

                            if getLeadingText == nil then
                                return v1
                            end

                            return (getLeadingText(a1)) .. v1
                        end
                    end,
                    {getContent, getLeadingText, u10}
                ))
            ),
            LayoutOrder = a1.LayoutOrder,
        }
    )
end