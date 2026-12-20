-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useConversationModal
-- Decompile time: 4.70 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState

return function(a1, a2) -- Line: 8; upvalues: React (val), Signals (val), useSignalState (val); types: a2: string?
    local v1 = {a1, a2}
    local v2 = React.useMemo(
        function() -- Line: 9; upvalues: Signals (upval), a2 (val), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 10; upvalues: a2 (upval), a1 (upval)
                if not a2 then
                    return nil
                end

                return (a1(a1_2))[a2]
            end)
        end,
        v1
    )

    useSignalState(v2)

    return v2(false)
end