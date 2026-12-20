-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Reducers.Users.byUserId
-- Decompile time: 2.36 ms

local RoduxUsers = script:FindFirstAncestor("RoduxUsers")
local Parent = RoduxUsers.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local Actions = RoduxUsers.Actions
local Models = RoduxUsers.Models
local UserRemoved = require(Actions.UserRemoved)
local UserUpdated = require(Actions.UserUpdated)
local UserModel = require(Models.UserModel)
local u23 = {}

local function u24(a1, a2) -- Line: 14; upvalues: UserModel (val), Cryo (val)
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = tostring(v.id)
        v2[v1] = (UserModel.new({
            id = v1,
            username = v.name or "",
            displayName = v.displayName or "",
            hasVerifiedBadge = v.hasVerifiedBadge,
            created = v.created,
        }))
    end

    return Cryo.Dictionary.join(a1, v2)
end

return function(a1)
    -- Line: 32
    -- upvalues: Rodux (val), u23 (val), u24 (val), UserUpdated (val), UserModel (val), Cryo (val), UserRemoved (val)
    local usersNetworking = a1.usersNetworking
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[usersNetworking.GetUserV2FromUserId.Succeeded.name] = function(a1, a2) -- Line: 37; upvalues: u24 (upval)
        return u24(
            a1,
            {a2.responseBody}
        )
    end

    v1[usersNetworking.GetSkinnyUsersFromUserIds.Succeeded.name] = function(a1, a2) -- Line: 41; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2) -- Line: 45; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 49; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 53
        -- upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[UserUpdated.name] = function(a1, a2) -- Line: 57; upvalues: UserModel (upval), Cryo (upval)
        assert((UserModel.isValid(a2.payload)))

        local join = Cryo.Dictionary.join
        local v1 = {}
        v1[a2.payload.id] = a2.payload

        return join(a1, v1)
    end

    v1[UserRemoved.name] = function(a1, a2) -- Line: 65; upvalues: Cryo (upval)
        assert(type(a2.payload.id) == "string", "Expected id to be a string")

        local join = Cryo.Dictionary.join
        local v1 = {}
        v1[a2.payload.id] = Cryo.None

        return join(a1, v1)
    end

    return createReducer(u23, v1)
end