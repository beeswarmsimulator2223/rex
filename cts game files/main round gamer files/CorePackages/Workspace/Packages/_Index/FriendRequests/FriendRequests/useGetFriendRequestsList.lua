-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendRequests.FriendRequests.useGetFriendRequestsList
-- Decompile time: 3.12 ms

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local u24 = (require(Parent.DataHydration.FriendsRequests)).FriendsRequestsStore.get()
local DataStatus = DataHydration.DataStatus
local u26 = {skipFetch = true}

return function(a1)
    -- Line: 22
    -- upvalues: React (val), u24 (val), u26 (val), Signals (val), DataStatus (val), SignalsReact (val)
    -- types: a1: table?
    local u4 = false

    if a1 ~= nil then
        u4 = a1.skipFetch == true
    end

    local u9 = true

    if a1 ~= nil then
        u9 = a1.forceFetch == true
    end

    local u14 = React.useMemo(
        function() -- Line: 26; upvalues: u24 (upval), u26 (upval)
            return u24.getFriendsRequests(u26)
        end,
        {}
    )
    local v1 = {u4, u9}

    React.useEffect(
        function() -- Line: 30; upvalues: u4 (val), u24 (upval), u9 (val)
            if not u4 then
                u24.getFriendsRequests({forceFetch = u9})
            end
        end,
        v1
    )

    v1 = {u14}
    local v2 = React.useMemo(
        function() -- Line: 36; upvalues: Signals (upval), u14 (val)
            return Signals.createComputed(function(a1) -- Line: 37; upvalues: u14 (upval)
                local v1 = u14.data(a1)

                if v1 then
                    return v1.requests
                end

                return {}
            end)
        end,
        v1
    )
    local v3 = {u14}
    local v4 = React.useMemo(
        function() -- Line: 43; upvalues: Signals (upval), u14 (val), DataStatus (upval)
            return Signals.createComputed(function(a1) -- Line: 44; upvalues: u14 (upval), DataStatus (upval)
                return (u14.status(a1)) == DataStatus.NotReady
            end)
        end,
        v3
    )

    return (SignalsReact.useSignalState(v2)), (SignalsReact.useSignalState(v4)),
        (React.useCallback(
            function() -- Line: 52; upvalues: u24 (upval)
                u24.fetchMoreFriendsRequests()
            end,
            {}
        ))
end