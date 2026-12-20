-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Adornments.MessageTimestamp
-- Decompile time: 1.92 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useInExperienceLocalization = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local useRobloxLocale = require(ChatUIPrimitives.Hooks.useRobloxLocale)
local formatTimestamp = require(script.Parent.Parent.MessageList.formatTimestamp)
local getRelativeTimestampLabel = require(script.Parent.getRelativeTimestampLabel)
local MessageClockContext = require(script.Parent.MessageClockContext)
local useMessageClock = require(script.Parent.useMessageClock)
local TimestampFormatContext = require(script.Parent.TimestampFormatContext)

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useInExperienceLocalization (val), useRobloxLocale (val), React (val), MessageClockContext (val)
    -- upvalues: useMessageClock (val), TimestampFormatContext (val), formatTimestamp (val), Signals (val)
    -- upvalues: getRelativeTimestampLabel (val), SignalsReact (val), Foundation (val)
    -- types: a1: table
    local u2 = useInExperienceLocalization()
    local u4 = useRobloxLocale()
    local v1 = React.useContext(MessageClockContext)
    local v2 = useMessageClock({enabled = v1 == nil})
    local u19 = if v1 == nil then v2 else v1
    local getSentAtUnixMilliseconds = a1.getSentAtUnixMilliseconds
    local u28 = React.useContext(TimestampFormatContext) == "absolute"

    return React.createElement(
        Foundation.Text,
        {
            tag = Foundation.Hooks.useDefaultTags(a1.tag, "auto-xy"),
            Text = SignalsReact.useSignalBinding(
                (React.useMemo(
                    function()
                        -- Line: 32
                        -- upvalues: formatTimestamp (upval), u4 (val), Signals (upval), getSentAtUnixMilliseconds (val)
                        -- upvalues: u19 (val), u28 (val), getRelativeTimestampLabel (upval), u2 (val)
                        local function formatAbsolute(a1, a2)
                            -- Line: 33
                            -- upvalues: formatTimestamp (upval), u4 (upval)
                            -- types: a1: number, a2: number
                            return formatTimestamp(a1, a2, u4)
                        end

                        return Signals.createComputed(function(a1)
                            -- Line: 36
                            -- upvalues: getSentAtUnixMilliseconds (upval), u19 (upval), u28 (upval)
                            -- upvalues: formatAbsolute (val), getRelativeTimestampLabel (upval), u2 (upval)
                            local v1 = getSentAtUnixMilliseconds(a1)
                            local v2 = u19(a1)

                            if u28 then
                                return formatAbsolute(v1, v2)
                            end

                            return getRelativeTimestampLabel(v1, v2, u2, formatAbsolute)
                        end)
                    end,
                    {getSentAtUnixMilliseconds, u19, u2, u4, u28}
                ))
            ),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end)