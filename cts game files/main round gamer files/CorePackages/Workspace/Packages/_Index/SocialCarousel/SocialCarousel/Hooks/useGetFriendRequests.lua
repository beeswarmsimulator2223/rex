-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useGetFriendRequests
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FriendsRequests = require(Parent.DataHydration.FriendsRequests)
local u25 = DataHydration.Friends.FriendsStore.get()
local u28 = FriendsRequests.FriendsRequestsStore.get()
local u29 = {skipFetch = true}

return function(a1)
    -- Line: 17
    -- upvalues: React (val), u28 (val), Signals (val), u25 (val), u29 (val), SignalsReact (val)
    -- types: a1: boolean?
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 18; upvalues: a1 (val), u28 (upval)
            if a1 == false then
                return nil
            end

            return (u28.getFriendsRequests())
        end,
        v1
    )

    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 22; upvalues: Signals (upval), u6 (val), u25 (upval), u29 (upval)
                return Signals.createComputed(function(a1) -- Line: 23; upvalues: u6 (upval), u25 (upval), u29 (upval)
                    local v1, v2, v3

                    if not (if not u6 then nil else u6.data(a1)) then
                        return {}
                    end

                    local v4 = {}
                    local v5 = nil
                    local v6 = nil

                    for i, j in v1.requests, v5, v6 do
                        v2 = u25.GetFriendshipStatus(j.id, u29)
                        v3 = if not v2 then nil else v2.data(a1)

                        if v3 == nil or v3 == Enum.FriendStatus.FriendRequestReceived then
                            table.insert(v4, j)
                        end
                    end

                    return v4
                end)
            end,
            {u6}
        ))
    )
end