-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.withMessageContent
-- Decompile time: 0.99 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)

require(Parent.Signals)

local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)

require(script.Parent.Parent.Types)

return function(a1, a2)
    -- Line: 28
    -- upvalues: React (val), FFlagExpChatMessageListTranslationAndRephrase (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val)
    -- types: a2: function
    return function(a1_2)
        -- Line: 32
        -- upvalues: React (upval), a2 (val), a1 (val), FFlagExpChatMessageListTranslationAndRephrase (upval)
        -- upvalues: FFlagExpChatMessageListInlineMetrics (upval)
        -- types: a1_2: table
        return React.createElement(
            a1,
            {
                getContent = React.useMemo(
                    function() -- Line: 33; upvalues: a2 (upval), a1_2 (val)
                        return function(a1) -- Line: 34; upvalues: a2 (upval), a1_2 (upval)
                            local v1 = a2(a1_2.getContent(a1))
                            assert(v1 ~= nil, "Message content did not match its registered renderer")

                            return v1
                        end
                    end,
                    {a1_2.getContent}
                ),
                getMessageId = if not FFlagExpChatMessageListTranslationAndRephrase then nil else a1_2.getMessageId,
                LayoutOrder = a1_2.LayoutOrder,
                getLeadingText = if not FFlagExpChatMessageListInlineMetrics then nil else a1_2.getLeadingText,
            }
        )
    end
end