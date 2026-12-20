-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.FinishMessageRenderIntervals
-- Decompile time: 2.03 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useFinishChatWindowMessageRenderIntervals = require(ChatUIPrimitives.Hooks.useFinishChatWindowMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.MessageRenderedContext)

require(script.Parent.groupMessages)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), MessageRenderedContext (val), Signals (val), SignalsReact (val)
    -- upvalues: useFinishChatWindowMessageRenderIntervals (val)
    -- types: a1: table
    local itemSignal = a1.itemSignal
    local u5 = React.useContext(MessageRenderedContext)
    local v1 = {itemSignal}
    local u15 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 19; upvalues: Signals (upval), itemSignal (val)
                return Signals.createComputed(function(a1) -- Line: 20; upvalues: itemSignal (upval)
                    return itemSignal(a1).id
                end)
            end,
            v1
        ))
    )
    local v2 = {u15}
    local u24 = useFinishChatWindowMessageRenderIntervals(
        (React.useCallback(
            function() -- Line: 25; upvalues: u15 (val)
                return u15
            end,
            v2
        ))
    )
    local v3 = {u24, u5, u15}

    React.useEffect(
        function() -- Line: 29; upvalues: u5 (val), u15 (val), u24 (val)
            if u5 ~= nil then
                u5(u15)
                return
            end

            u24()
        end,
        v3
    )

    return nil
end