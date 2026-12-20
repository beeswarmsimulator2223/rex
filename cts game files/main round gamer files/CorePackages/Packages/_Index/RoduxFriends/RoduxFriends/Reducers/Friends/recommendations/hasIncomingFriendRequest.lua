-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.recommendations.hasIncomingFriendRequest
-- Decompile time: 2.54 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Actions = Parent_2.Actions
local RecommendationCreated = require(Actions.RecommendationCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)

require(Parent_2.roduxFriendsTypes)

local u22 = {}

return function(a1)
    -- Line: 17
    -- upvalues: Rodux (val), u22 (val), RecommendationCreated (val), llama (val), FriendRequestDeclined (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = u22
    local v2 = {}

    v2[RecommendationCreated.name] = function(a1, a2) -- Line: 21; upvalues: llama (upval)
        local recommendedUser = a2.payload.recommendedUser
        return llama.Dictionary.join(
            a1,
            {
                [(tostring(recommendedUser.id))] = not not recommendedUser.hasIncomingFriendRequest,
            }
        )
    end

    v2[friendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 33
        -- upvalues: llama (upval)
        return llama.Dictionary.join(
            a1,
            (llama.List.reduce(
                llama.List.filter(
                    a2.responseBody.data,
                    function(a1) -- Line: 37
                        return a1.contextType ~= "Contacts"
                    end,
                    {}
                ),
                function(a1, a2) -- Line: 41
                    local v1 = tostring(a2.id)
                    a1[v1] = not not a2.friendRequest

                    return a1
                end,
                {}
            ))
        )
    end

    v2[friendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 50
        -- upvalues: llama (upval)
        return llama.Dictionary.join(
            a1,
            (llama.List.reduce(
                a2.ids,
                function(a1, a2) -- Line: 55
                    a1[(tostring(a2))] = false
                    return a1
                end,
                {}
            ))
        )
    end

    v2[FriendRequestDeclined.name] = function(a1, a2) -- Line: 63; upvalues: llama (upval)
        return llama.Dictionary.join(
            a1,
            (llama.List.reduce(
                a2.ids,
                function(a1, a2) -- Line: 68
                    a1[(tostring(a2))] = false
                    return a1
                end,
                {}
            ))
        )
    end

    v2[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function(a1) -- Line: 76; upvalues: u22 (upval)
        return u22
    end

    return createReducer(v1, v2)
end