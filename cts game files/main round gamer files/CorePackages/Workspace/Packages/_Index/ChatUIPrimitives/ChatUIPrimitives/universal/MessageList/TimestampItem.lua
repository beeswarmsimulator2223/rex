-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.TimestampItem
-- Decompile time: 2.67 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useRobloxLocale = require(ChatUIPrimitives.Hooks.useRobloxLocale)

require(script.Parent.groupMessages)

local formatTimestamp = require(script.Parent.formatTimestamp)
local Sizing = require(script.Parent.Parent.Sizing)
local FFlagExpChatLocalizeMessageTimestamp = require(ChatUIPrimitives.Flags.FFlagExpChatLocalizeMessageTimestamp)

local function TimestampText(a1)
    -- Line: 18
    -- upvalues: Sizing (val), Foundation (val), React (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            tag = Foundation.Hooks.useDefaultTags((Sizing.useSizing()).timestamp.tag, "size-full-0 auto-y text-align-x-center"),
            Text = a1.label,
        }
    )
end

if FFlagExpChatLocalizeMessageTimestamp then
    return function(a1)
        -- Line: 27
        -- upvalues: useRobloxLocale (val), React (val), Signals (val), formatTimestamp (val), SignalsReact (val)
        -- upvalues: TimestampText (val)
        -- types: a1: table
        local u2 = useRobloxLocale()
        local itemSignal = a1.itemSignal

        return React.createElement(
            TimestampText,
            {
                label = SignalsReact.useSignalBinding(
                    (React.useMemo(
                        function()
                            -- Line: 30
                            -- upvalues: Signals (upval), itemSignal (val), formatTimestamp (upval), u2 (val)
                            return Signals.createComputed(function(a1)
                                -- Line: 31
                                -- upvalues: itemSignal (upval), formatTimestamp (upval), u2 (upval)
                                local v1 = itemSignal(a1)
                                return formatTimestamp(v1.displayUnixMilliseconds, v1.referenceUnixMilliseconds, u2)
                            end)
                        end,
                        {itemSignal, u2}
                    ))
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 40
    -- upvalues: SignalsReact (val), formatTimestamp (val), React (val), TimestampText (val)
    -- types: a1: table
    return React.createElement(
        TimestampText,
        {
            label = SignalsReact.useSignalBinding(function(a1_2) -- Line: 41; upvalues: a1 (val), formatTimestamp (upval)
                local v1 = a1.itemSignal(a1_2)
                return formatTimestamp(v1.displayUnixMilliseconds, v1.referenceUnixMilliseconds)
            end),
        }
    )
end