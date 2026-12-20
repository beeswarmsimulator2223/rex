-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact.useGetIsFriendWith
-- Decompile time: 1.39 ms

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)
local u21 = DataHydration.Friends.FriendsStore.get()
local DataStatus = DataHydration.DataStatus

return function(a1)
    -- Line: 14
    -- upvalues: React (val), u21 (val), Signals (val), DataStatus (val), SignalsReact (val)
    -- types: a1: string?
    local u4 = if not a1 then "" else tostring(a1)
    local v1 = {u4}
    local u11 = React.useMemo(
        function() -- Line: 17; upvalues: u4 (val), u21 (upval)
            if u4 == "" then
                return nil
            end

            return u21.GetIsFriendWith(u4)
        end,
        v1
    )
    local v2 = {u11}
    local v3 = React.useMemo(
        function() -- Line: 24; upvalues: Signals (upval), u11 (val)
            return Signals.createComputed(function(a1) -- Line: 25; upvalues: u11 (upval)
                if u11 then
                    return (u11.data(a1))
                end

                return nil
            end)
        end,
        v2
    )
    local v4 = {u11}
    v1 = React.useMemo(
        function() -- Line: 30; upvalues: Signals (upval), u11 (val), DataStatus (upval)
            return Signals.createComputed(function(a1) -- Line: 31; upvalues: u11 (upval), DataStatus (upval)
                if u11 then
                    return (u11.status(a1))
                end

                return DataStatus.NotReady
            end)
        end,
        v4
    )

    return (SignalsReact.useSignalState(v3)), (SignalsReact.useSignalState(v1))
end