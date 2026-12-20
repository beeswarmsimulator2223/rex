-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFriendRequestsBadgeCount
-- Decompile time: 1.39 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local FriendsRequestsStore = (require(Parent.DataHydration.FriendsRequests)).FriendsRequestsStore

return function(a1)
    -- Line: 25
    -- upvalues: useSelector (val), React (val), FriendsRequestsStore (val), useSignalState (val)
    -- types: a1: number
    local v1 = {
        (useSelector(function(a1) -- Line: 26
            return a1.LocalUserId
        end)),
    }
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 29; upvalues: FriendsRequestsStore (upval)
                return (FriendsRequestsStore.get().getFriendsRequestCount({skipFetch = true}))
            end,
            v1
        )).data
    )

    if v2 ~= nil then
        return v2
    end

    return a1
end