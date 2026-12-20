-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useFriendRequestSuggestions
-- Decompile time: 3.03 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local FriendRequests = require(Parent.FriendRequests)

require(script.Parent.SuggestedUserTypes)

local useGetFriendRequestsList = FriendRequests.useGetFriendRequestsList
local u30 = DataHydration.Friends.FriendsStore.get()
local u31 = {skipFetch = true}

return function(a1, a2)
    -- Line: 22
    -- upvalues: useGetFriendRequestsList (val), u31 (val), React (val), Signals (val), u30 (val), SignalsReact (val)
    -- types: a1: number, a2: boolean
    local u7, u8 = useGetFriendRequestsList(if not a2 then u31 else nil)
    local v1 = {u7}
    local u18 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 25; upvalues: Signals (upval), u7 (val), u30 (upval), u31 (upval)
                return Signals.createComputed(function(a1) -- Line: 26; upvalues: u7 (upval), u30 (upval), u31 (upval)
                    local v1
                    local v2 = {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in u7, v3, v4 do
                        v1 = u30.GetFriendshipStatus(j.id, u31).data(a1)

                        if v1 == nil or v1 == Enum.FriendStatus.FriendRequestReceived then
                            table.insert(v2, j)
                        end
                    end

                    return v2
                end)
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 39; upvalues: u18 (val), a1 (val), u8 (val)
            local v1 = {}
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in u18, v3, v4 do
                if i <= a1 then
                    table.insert(
                        v1,
                        {userId = j.id, request = j}
                    )
                end

                table.insert(v2, j.id)
            end

            return {items = v1, isLoading = u8, senderUserIds = v2}
        end,
        {u18, u8, a1}
    )
end