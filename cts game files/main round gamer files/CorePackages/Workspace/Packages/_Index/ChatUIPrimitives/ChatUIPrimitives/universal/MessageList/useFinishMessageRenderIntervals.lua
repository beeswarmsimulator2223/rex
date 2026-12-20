-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.useFinishMessageRenderIntervals
-- Decompile time: 1.06 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useFinishChatWindowMessageRenderIntervals = require(ChatUIPrimitives.Hooks.useFinishChatWindowMessageRenderIntervals)

require(script.Parent.groupMessages)

return function(a1)
    -- Line: 13
    -- upvalues: React (val), Signals (val), SignalsReact (val), useFinishChatWindowMessageRenderIntervals (val)
    local v1 = {a1}
    local u10 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 14; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 15; upvalues: a1 (upval)
                    return a1(a1_2).id
                end)
            end,
            v1
        ))
    )
    local v2 = {u10}
    local u19 = useFinishChatWindowMessageRenderIntervals(
        (React.useCallback(
            function() -- Line: 20; upvalues: u10 (val)
                return u10
            end,
            v2
        ))
    )
    local v3 = {u19}

    React.useEffect(
        function() -- Line: 24; upvalues: u19 (val)
            u19()
        end,
        v3
    )
end