-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.friendshipStatus
-- Decompile time: 11.69 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Actions = Parent_2.Actions
local FriendshipCreated = require(Actions.FriendshipCreated)
local FriendshipDestroyed = require(Actions.FriendshipDestroyed)
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)

require(Parent_2.roduxFriendsTypes)

local u27 = {}

local function mapFriendshipStatusToEnum(a1) -- Line: 16; types: a1: string
    if a1 == "NotFriends" then
        return Enum.FriendStatus.NotFriend
    end

    if a1 == "Friends" then
        return Enum.FriendStatus.Friend
    end

    if a1 == "RequestSent" then
        return Enum.FriendStatus.FriendRequestSent
    end

    if a1 == "RequestReceived" then
        return Enum.FriendStatus.FriendRequestReceived
    end

    return Enum.FriendStatus.Unknown
end

local function difference(a1, a2) -- Line: 30; types: a1: table, a2: table
    local v1 = {}

    for k, v in pairs(a1) do
        v1[v] = true
    end

    for k2, i in pairs(a2) do
        v1[i] = nil
    end

    local v2 = {}
    local v3 = 0

    for k3, j in pairs(a1) do
        if v1[j] then
            v3 = v3 + 1
            v2[v3] = j
        end
    end

    return v2
end

return function(a1)
    -- Line: 52
    -- upvalues: Rodux (val), u27 (val), llama (val), difference (val), FriendshipDestroyed (val)
    -- upvalues: FriendshipCreated (val), FriendRequestCreated (val), FriendRequestDeclined (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendshipStatus.Succeeded.name] = function(a1, a2) -- Line: 55; upvalues: llama (upval)
        local status, v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            status = v.status
            v2[v1] = if status ~= "NotFriends" then
                if status ~= "Friends" then
                    if status ~= "RequestSent" then
                        if status ~= "RequestReceived" then
                            Enum.FriendStatus.Unknown
                        else
                            Enum.FriendStatus.FriendRequestReceived
                    else
                        Enum.FriendStatus.FriendRequestSent
                else
                    Enum.FriendStatus.Friend
            else
                Enum.FriendStatus.NotFriend
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[friendsNetworking.GetFriendshipStatuses.Succeeded.name] = function(a1, a2) -- Line: 66; upvalues: llama (upval)
        local status, v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            status = v.status
            v2[v1] = if status ~= "NotFriends" then
                if status ~= "Friends" then
                    if status ~= "RequestSent" then
                        if status ~= "RequestReceived" then
                            Enum.FriendStatus.Unknown
                        else
                            Enum.FriendStatus.FriendRequestReceived
                    else
                        Enum.FriendStatus.FriendRequestSent
                else
                    Enum.FriendStatus.Friend
            else
                Enum.FriendStatus.NotFriend
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[friendsNetworking.GetExtendedFriendshipStatus.Succeeded.name] = function(a1, a2)
        -- Line: 77
        -- upvalues: llama (upval)
        local v1 = tostring(a2.ids[1])
        local join = llama.Dictionary.join
        local v2 = {}
        local status = a2.responseBody.status
        v2[v1] = if status ~= "NotFriends" then
            if status ~= "Friends" then
                if status ~= "RequestSent" then
                    if status ~= "RequestReceived" then
                        Enum.FriendStatus.Unknown
                    else
                        Enum.FriendStatus.FriendRequestReceived
                else
                    Enum.FriendStatus.FriendRequestSent
            else
                Enum.FriendStatus.Friend
        else
            Enum.FriendStatus.NotFriend

        return join(a1, v2)
    end

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 82
        -- upvalues: llama (upval), difference (upval)
        local join, join_2, v1
        local v2 = llama.Dictionary.keys(
            llama.Dictionary.filter(
                a1,
                function(a1) -- Line: 86
                    return a1 == Enum.FriendStatus.Friend
                end
            )
        )
        local v3 = llama.List.map(
            llama.Dictionary.values(a2.responseBody.data),
            function(a1) -- Line: 89
                return (tostring(a1.id))
            end
        )
        local v4 = difference(v3, v2)
        local v5 = difference(v2, v3)
        local v6 = a1

        for k, v in pairs(v4) do
            join_2 = llama.Dictionary.join
            v1 = {}
            v1[v] = Enum.FriendStatus.Friend
            v6 = join_2(v6, v1)
        end

        for k2, i in pairs(v5) do
            join = llama.Dictionary.join
            v1 = {}
            v1[i] = Enum.FriendStatus.Unknown
            v6 = join(v6, v1)
        end

        return v6
    end

    v1[friendsNetworking.UnfriendTargetUserId.Succeeded.name] = function(a1, a2) -- Line: 108; upvalues: llama (upval)
        local v1 = tostring(a2.namedIds.users)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.NotFriend

        return join(a1, v2)
    end

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 118
        -- upvalues: llama (upval)
        local v1 = tostring(a2.ids[1])
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.Friend

        return join(a1, v2)
    end

    v1[friendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 128
        -- upvalues: llama (upval)
        local v1
        local v2 = {}

        for k, v in pairs(a2.ids) do
            v1 = tostring(v)
            v2[v1] = Enum.FriendStatus.NotFriend
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 140; upvalues: llama (upval)
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            v2[v1] = Enum.FriendStatus.FriendRequestReceived
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function(a1) -- Line: 152; upvalues: llama (upval)
        local v1
        local v2 = {}

        for k, v in pairs(a1) do
            if v == Enum.FriendStatus.FriendRequestReceived then
                v1 = tostring(k)
                v2[v1] = Enum.FriendStatus.NotFriend
            end
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[friendsNetworking.RequestFriendshipFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 164
        -- upvalues: llama (upval)
        local v1 = tostring(a2.namedIds.users)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.FriendRequestSent

        return join(a1, v2)
    end

    v1[friendsNetworking.RequestFriendshipFromContactId.Succeeded.name] = function(a1, a2)
        -- Line: 174
        -- upvalues: llama (upval)
        local v1 = tostring(a2.namedIds.contacts)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.FriendRequestSent

        return join(a1, v2)
    end

    v1[FriendshipDestroyed.name] = function(a1, a2) -- Line: 184; upvalues: llama (upval)
        local v1 = tostring(a2.payload.userId1)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.NotFriend

        return join(a1, v2)
    end

    v1[FriendshipCreated.name] = function(a1, a2) -- Line: 194; upvalues: llama (upval)
        local v1 = tostring(a2.payload.userId1)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.Friend

        return join(a1, v2)
    end

    v1[FriendRequestCreated.name] = function(a1, a2) -- Line: 204; upvalues: llama (upval)
        local v1 = tostring(a2.requesteeId)
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = Enum.FriendStatus.FriendRequestReceived

        return join(a1, v2)
    end

    v1[FriendRequestDeclined.name] = function(a1, a2) -- Line: 214; upvalues: llama (upval)
        local v1
        local v2 = {}

        for k, v in pairs(a2.ids) do
            v1 = tostring(v)
            v2[v1] = Enum.FriendStatus.NotFriend
        end

        return llama.Dictionary.join(a1, v2)
    end

    return createReducer(u27, v1)
end