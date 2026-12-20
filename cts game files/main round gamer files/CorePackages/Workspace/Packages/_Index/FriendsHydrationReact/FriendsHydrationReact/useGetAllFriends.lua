-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact.useGetAllFriends
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local u18 = (require(Parent.DataHydration)).Friends.FriendsStore.get()

return function() -- Line: 14; upvalues: React (val), u18 (val), SignalsReact (val)
    local v1 = React.useMemo(
        function() -- Line: 15; upvalues: u18 (upval)
            return u18.GetAllFriends()
        end,
        {}
    )
    local v2 = React.useMemo(
        function() -- Line: 18; upvalues: u18 (upval)
            return u18.GetAllFriendsStatus()
        end,
        {}
    )

    return (SignalsReact.useSignalState(v1)), (SignalsReact.useSignalState(v2)),
        (React.useCallback(
            function() -- Line: 25; upvalues: u18 (upval)
                u18.FetchMoreFriends()
            end,
            {}
        ))
end