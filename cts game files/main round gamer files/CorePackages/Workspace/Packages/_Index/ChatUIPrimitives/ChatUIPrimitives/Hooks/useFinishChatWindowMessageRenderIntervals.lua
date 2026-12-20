-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useFinishChatWindowMessageRenderIntervals
-- Decompile time: 0.79 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local ExpChatPerfTracker = require(ChatUIPrimitives.Telemetry.ExpChatPerfTracker)

return function(a1) -- Line: 29; upvalues: React (val), ExpChatPerfTracker (val); types: a1: function
    return React.useCallback(
        function() -- Line: 30; upvalues: a1 (val), ExpChatPerfTracker (upval)
            local v1 = a1() or "UNKNOWN_MESSAGE_ID"
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.MessageReceiveToWindowRenderInterval,
                {messageId = v1}
            )

            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                {messageId = v1}
            )
        end,
        {a1}
    )
end