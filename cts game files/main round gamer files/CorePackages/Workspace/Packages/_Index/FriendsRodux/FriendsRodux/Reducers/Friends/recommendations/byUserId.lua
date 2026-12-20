-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.recommendations.byUserId
-- Decompile time: 7.44 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Models = Parent_2.Models
local Recommendation = require(Models.Recommendation)
local Actions = Parent_2.Actions
local RecommendationCreated = require(Actions.RecommendationCreated)
local FriendshipCreated = require(Actions.FriendshipCreated)
local RecommendationDestroyed = require(Actions.RecommendationDestroyed)

require(Parent_2.roduxFriendsTypes)

local u29 = {}

local function v1(a1, a2) -- Line: 17; upvalues: llama (val); types: a1: table
    local v1 = a2[a1.baseUserId]

    if v1 then
        return (llama.Dictionary.removeKey(v1, a1.recommendedUserId))
    end

    return nil
end

local function u31(a1, a2) -- Line: 26; upvalues: llama (val)
    local join = llama.Dictionary.join
    local v1 = {}
    local userId1 = a1.userId1
    local v2 = {baseUserId = a1.userId1, recommendedUserId = a1.userId2}
    local v3 = a2[v2.baseUserId]
    v1[userId1] = if not v3 then
        nil
    else
        llama.Dictionary.removeKey(v3, v2.recommendedUserId)
    local userId2 = a1.userId2
    v2 = {baseUserId = a1.userId2, recommendedUserId = a1.userId1}
    v3 = a2[v2.baseUserId]
    v1[userId2] = if not v3 then
        nil
    else
        llama.Dictionary.removeKey(v3, v2.recommendedUserId)

    return join(a2, v1)
end

local function v2(a1, a2) -- Line: 39; upvalues: llama (val), u31 (val)
    local u2 = a2
    llama.Dictionary.map(
        a1.users,
        function(a1_2) -- Line: 42; upvalues: u2 (ref), u31 (upval), a1 (val)
            u2 = u31(
                {userId1 = a1.baseFriendId, userId2 = tostring(a1_2.id)},
                u2
            )
        end
    )

    return u2
end

return function(a1)
    -- Line: 52
    -- upvalues: Rodux (val), u29 (val), RecommendationCreated (val), llama (val), Recommendation (val)
    -- upvalues: RecommendationDestroyed (val), FriendshipCreated (val), u31 (val)
    local friendsNetworking = a1.friendsNetworking
    local networkingBlocking = a1.networkingBlocking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[RecommendationCreated.name] = function(a1, a2) -- Line: 57; upvalues: llama (upval), Recommendation (upval)
        local v1 = tostring(a2.payload.baseUserId)
        local v2 = tostring(a2.payload.recommendedUser.id)
        local v3 = a1[v1] or {}
        local join = llama.Dictionary.join
        local v4 = {}
        local join_2 = llama.Dictionary.join
        local v5 = {}
        v5[v2] = (Recommendation.format(a2.payload.recommendedUser))
        v4[v1] = (join_2(v3, v5))

        return join(a1, v4)
    end

    v1[RecommendationDestroyed.name] = function(a1, a2) -- Line: 74; upvalues: llama (upval)
        local join = llama.Dictionary.join
        local v1 = {}
        local baseUserId = a2.payload.baseUserId
        local payload = a2.payload
        local v2 = a1[payload.baseUserId]
        v1[baseUserId] = if not v2 then
            nil
        else
            llama.Dictionary.removeKey(v2, payload.recommendedUserId)

        return join(a1, v1)
    end

    v1[friendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 83
        -- upvalues: llama (upval), Recommendation (upval)
        local v1 = tostring(a2.namedIds.users)
        local data = a2.responseBody.data
        local v2 = llama.Dictionary.map(
            data,
            function(a1, a2) -- Line: 90; upvalues: Recommendation (upval)
                local contactId = if a1.contextType ~= "Contacts" then
                    tostring(a1.id)
                else
                    a1.contactId
                return (Recommendation.format({
                    id = contactId,
                    contactId = a1.contactId,
                    mutualFriendsList = a1.mutualFriendsList,
                    rank = a1.rank,
                    contextType = a1.contextType,
                    thumbnailEntities = a1.thumbnailEntities,
                    displayName = a1.displayName,
                })), contactId
            end
        )
        local v3 = a1[v1] or {}
        local join = llama.Dictionary.join
        local v4 = {}
        v4[v1] = (llama.Dictionary.join(v3, v2))

        return join(a1, v4)
    end

    v1[FriendshipCreated.name] = function(a1, a2) -- Line: 112; upvalues: u31 (upval)
        return u31(a2.payload, a1)
    end

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 119
        -- upvalues: llama (upval), u31 (upval)
        local u2 = {}
        u2.baseFriendId = tostring(a2.namedIds.users)
        u2.users = a2.responseBody.data
        local u9 = a1

        llama.Dictionary.map(
            u2.users,
            function(a1) -- Line: 42; upvalues: u9 (ref), u31 (upval), u2 (val)
                u9 = u31(
                    {userId1 = u2.baseFriendId, userId2 = tostring(a1.id)},
                    u9
                )
            end
        )

        return u9
    end

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 129
        -- upvalues: u31 (upval)
        return u31(
            {
                userId1 = tostring(a2.additionalData.currentUserId),
                userId2 = tostring(a2.ids[1]),
            },
            a1
        )
    end

    v1[networkingBlocking.BlockUserById.Succeeded.name] = function(a1, a2) -- Line: 142; upvalues: u31 (upval)
        return u31(
            {
                userId1 = tostring(a2.additionalData.currentUserId),
                userId2 = tostring(a2.namedIds.users),
            },
            a1
        )
    end

    return createReducer(u29, v1)
end