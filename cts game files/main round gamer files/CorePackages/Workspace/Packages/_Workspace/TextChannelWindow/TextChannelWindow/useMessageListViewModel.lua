-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useMessageListViewModel
-- Decompile time: 4.00 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)

require(Parent.ChatUIPrimitives.MessageList)

local FFlagExpChatMessageListInlineMetrics = ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics
local createProjector = require(script.Parent.toMessageEnvelopes).createProjector
local TextChannelWindowPerfTracker = ChatUIPrimitives.Telemetry.TextChannelWindowPerfTracker
local u28 = Signals.createSignal({})

return function(a1)
    -- Line: 32
    -- upvalues: u28 (val), React (val), createProjector (val), Signals (val), TextChannelWindowPerfTracker (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val)
    -- types: a1: table
    local messagesSignal = a1.messagesSignal

    if not messagesSignal then
        messagesSignal = u28
    end

    local v1 = {messagesSignal}

    return {
        displayMode = "inline",
        groupingEnabled = false,
        getMessageEnvelopes = React.useMemo(
            function() -- Line: 34; upvalues: createProjector (upval), Signals (upval), messagesSignal (val)
                local u1 = createProjector()
                return Signals.createComputed(function(a1) -- Line: 36; upvalues: u1 (val), messagesSignal (upval)
                    return u1(messagesSignal(a1))
                end)
            end,
            v1
        ),
        onUserScrollInput = a1.onScroll,
        onMessageRendered = TextChannelWindowPerfTracker.finishMessageIntervals,
        display = if not FFlagExpChatMessageListInlineMetrics then
            nil
        else
            {mode = "inline", showAvatars = a1.showAvatars},
    }
end