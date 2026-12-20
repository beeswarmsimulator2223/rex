-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact.useGetOnlineFriendsByUniverseId
-- Decompile time: 1.47 ms

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local u21 = (require(Parent.DataHydration)).Friends.FriendsStore.get()

return function(a1)
    -- Line: 15
    -- upvalues: React (val), u21 (val), Signals (val), SignalsReact (val)
    -- types: a1: string
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 16; upvalues: u21 (upval), a1 (val)
            return u21.GetOnlineFriendsByUniverseId(a1)
        end,
        v1
    )
    local v2 = {u6}
    local v3 = React.useMemo(
        function() -- Line: 20; upvalues: Signals (upval), u6 (val)
            return Signals.createComputed(function(a1) -- Line: 21; upvalues: u6 (upval)
                return u6(a1)
            end)
        end,
        v2
    )
    v1 = React.useMemo(
        function() -- Line: 26; upvalues: u21 (upval)
            return u21.GetOnlineFriendsStatus()
        end,
        {}
    )

    return (SignalsReact.useSignalState(v3)), (SignalsReact.useSignalState(v1))
end