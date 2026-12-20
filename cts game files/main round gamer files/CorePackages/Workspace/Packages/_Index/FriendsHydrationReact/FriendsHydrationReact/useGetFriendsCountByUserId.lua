-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact.useGetFriendsCountByUserId
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)
local u21 = DataHydration.Friends.FriendsStore.get()
local DataStatus = DataHydration.DataStatus

return function(a1, a2)
    -- Line: 14
    -- upvalues: React (val), u21 (val), Signals (val), DataStatus (val), SignalsReact (val)
    -- types: a1: string?, a2: table?
    local u5 = if not a1 then "" else tostring(a1)
    local v1 = {u5, a2}
    local u14 = React.useMemo(
        function() -- Line: 20; upvalues: u5 (val), u21 (upval), a2 (val)
            if u5 == "" then
                return nil
            end

            return u21.GetFriendsCountByUserId(u5, a2)
        end,
        v1
    )
    local v2 = {u14}
    local v3 = React.useMemo(
        function() -- Line: 27; upvalues: Signals (upval), u14 (val)
            return Signals.createComputed(function(a1) -- Line: 28; upvalues: u14 (upval)
                if u14 then
                    return (u14.data(a1))
                end

                return nil
            end)
        end,
        v2
    )
    local v4 = {u14}
    v1 = React.useMemo(
        function() -- Line: 33; upvalues: Signals (upval), u14 (val), DataStatus (upval)
            return Signals.createComputed(function(a1) -- Line: 34; upvalues: u14 (upval), DataStatus (upval)
                if u14 then
                    return (u14.status(a1))
                end

                return DataStatus.NotReady
            end)
        end,
        v4
    )

    return (SignalsReact.useSignalState(v3)), (SignalsReact.useSignalState(v1))
end