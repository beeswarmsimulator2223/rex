-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.useHandlePresenceEvent
-- Decompile time: 2.60 ms

local FriendsCommon = script:FindFirstAncestor("FriendsCommon")
local Parent = FriendsCommon.Parent
local React = require(Parent.React)
local ApolloFriends = require(Parent.ApolloFriends)
local queries = (require(Parent.ApolloLocalState)).queries
local userIdExists = require(Parent.SocialCommon).Utils.userIdExists
local ApolloClient = require(Parent.ApolloClient)
local useQuery = ApolloClient.useQuery
local useApolloClient = ApolloClient.useApolloClient
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local handlePresenceEventWithScores = require(FriendsCommon.EventHandlers.handlePresenceEventWithScores)

return function()
    -- Line: 38
    -- upvalues: useLocalUserId (val), useApolloClient (val), useQuery (val), queries (val), userIdExists (val)
    -- upvalues: ApolloFriends (val), React (val), handlePresenceEventWithScores (val)
    local u1 = useLocalUserId()
    local u3 = useApolloClient()
    local u17 = useQuery(
        queries.onlineFriendsByUserId,
        {
            notifyOnNetworkStatusChange = true,
            skip = not userIdExists(u1),
            variables = {userId = u1, sort = ApolloFriends.Enums.Sort.FriendshipScore},
        }
    )
    local v1 = {u1, u3, u17}
    local v2 = {u17}

    return {
        handleNewEvent = React.useCallback(
            function(a1, a2, a3)
                -- Line: 52
                -- upvalues: handlePresenceEventWithScores (upval), u1 (val), u3 (val), u17 (val)
                handlePresenceEventWithScores({
                    localUserId = u1,
                    apolloClient = u3,
                    onlineFriendsRef = u17,
                    updatedPresences = a1,
                    updatedSortScores = a2,
                    rtnMessageId = a3,
                })
            end,
            v1
        ),
        refetchOnlineFriends = React.useCallback(
            function() -- Line: 63; upvalues: u17 (val)
                return u17.refetch()
            end,
            v2
        ),
    }
end