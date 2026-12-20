-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useInServerSuggestions
-- Decompile time: 5.63 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetInServerPlayersStore = require(FriendsChat.Stores.GetInServerPlayersStore)

require(script.Parent.SuggestedUserTypes)

local DataStatus = DataHydration.DataStatus
local u28 = {
    [Enum.FriendStatus.NotFriend] = true,
    [Enum.FriendStatus.FriendRequestSent] = true,
    [Enum.FriendStatus.FriendRequestReceived] = true,
}

local function isSameEligibility(a1, a2) -- Line: 30; types: a1: table, a2: table
    if a1.isPending == a2.isPending
        and a1.isEnabled == a2.isEnabled
        and #a1.userIds == #a2.userIds then
        for i, j in a1.userIds do
            if a2.userIds[i] ~= j then
                return false
            end
        end

        return true
    end

    return false
end

return function(a1, a2)
    -- Line: 46
    -- upvalues: React (val), DataHydration (val), Signals (val), GetInServerPlayersStore (val), DataStatus (val)
    -- upvalues: u28 (val), isSameEligibility (val), SignalsReact (val)
    -- types: a1: table, a2: boolean
    local useMemo = React.useMemo
    local v1 = {table.concat(a1, ","), a2}
    local u15 = SignalsReact.useSignalState(
        (useMemo(
            function()
                -- Line: 47
                -- upvalues: DataHydration (upval), a1 (val), Signals (upval), a2 (val), GetInServerPlayersStore (upval)
                -- upvalues: DataStatus (upval), u28 (upval), isSameEligibility (upval)
                local u4 = DataHydration.Friends.FriendsStore.get()
                local u5 = {}

                for i, j in a1 do
                    u5[j] = true
                end

                return Signals.createComputed(
                    function(a1)
                        -- Line: 54
                        -- upvalues: a2 (upval), GetInServerPlayersStore (upval), u5 (val), u4 (val), DataStatus (upval)
                        -- upvalues: u28 (upval)
                        local v1, v2

                        if not a2 then
                            return {isPending = false, isEnabled = false, userIds = {}}
                        end

                        local v3 = {}
                        local v4 = false
                        local v5 = 0
                        local v6 = a1

                        for i, j in GetInServerPlayersStore(false).getUserIds(a1) do
                            if v5 >= 25 then
                                break
                            end

                            if not u5[j] then
                                v5 = v5 + 1
                                v2 = u4.GetFriendshipStatus(j)
                                v1 = v2.data(v6)

                                if v1 == nil then
                                    v4 = v4 or (v2.status(v6)) == DataStatus.NotReady
                                elseif u28[v1] then
                                    table.insert(v3, j)
                                end
                            end
                        end

                        return {isEnabled = true, userIds = v3, isPending = v4}
                    end,
                    isSameEligibility
                )
            end,
            v1
        ))
    )
    local u19 = React.useRef(false)
    local isPending = not u19.current

    if isPending then
        isPending = u15.isPending

        if not isPending then
            isPending = u15.isEnabled ~= a2
        end
    end

    local v2 = {isPending, a2}
    React.useLayoutEffect(
        function() -- Line: 83; upvalues: isPending (val), a2 (val), u19 (val)
            if not isPending and a2 then
                u19.current = true
            end
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 89; upvalues: u15 (val), isPending (val)
            return {userIds = u15.userIds, isLoading = isPending}
        end,
        {u15, isPending}
    )
end