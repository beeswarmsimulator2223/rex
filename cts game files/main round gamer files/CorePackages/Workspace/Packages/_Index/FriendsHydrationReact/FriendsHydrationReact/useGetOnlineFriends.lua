-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact.useGetOnlineFriends
-- Decompile time: 1.00 ms

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local u21 = (require(Parent.DataHydration)).Friends.FriendsStore.get()

return function() -- Line: 15; upvalues: React (val), u21 (val), Signals (val), SignalsReact (val)
    local u4 = React.useMemo(
        function() -- Line: 16; upvalues: u21 (upval)
            return u21.GetOnlineFriends()
        end,
        {}
    )
    local v1 = {u4}
    local v2 = React.useMemo(
        function() -- Line: 20; upvalues: Signals (upval), u4 (val)
            return Signals.createComputed(function(a1) -- Line: 21; upvalues: u4 (upval)
                return u4(a1)
            end)
        end,
        v1
    )
    local v3 = React.useMemo(
        function() -- Line: 26; upvalues: u21 (upval)
            return u21.GetOnlineFriendsStatus()
        end,
        {}
    )

    return (SignalsReact.useSignalState(v2)), (SignalsReact.useSignalState(v3))
end