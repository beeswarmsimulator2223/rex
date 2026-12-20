-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Reducers.Users.byUsername
-- Decompile time: 4.59 ms

local RoduxUsers = script:FindFirstAncestor("RoduxUsers")
local Parent = RoduxUsers.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local Actions = RoduxUsers.Actions
local Models = RoduxUsers.Models
local UserRemoved = require(Actions.UserRemoved)
local UserUpdated = require(Actions.UserUpdated)
local UserModel = require(Models.UserModel)

local function v1(a1, a2) -- Line: 13
    for k, v in pairs(a2) do
        if v == a1 then
            return k
        end
    end

    return nil
end

local function u24(a1, a2) -- Line: 25; upvalues: Cryo (val)
    local v1 = {}

    for i, v in ipairs(a2) do
        if v.name then
            v1[v.name] = (tostring(v.id))
        end
    end

    return Cryo.Dictionary.join(a1, v1)
end

local u25 = {}

return function(a1)
    -- Line: 37
    -- upvalues: Rodux (val), u25 (val), u24 (val), UserUpdated (val), UserModel (val), Cryo (val), UserRemoved (val)
    local usersNetworking = a1.usersNetworking
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[usersNetworking.GetUserV2FromUserId.Succeeded.name] = function(a1, a2) -- Line: 42; upvalues: u24 (upval)
        return u24(
            a1,
            {a2.responseBody}
        )
    end

    v1[usersNetworking.GetSkinnyUsersFromUserIds.Succeeded.name] = function(a1, a2) -- Line: 46; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2) -- Line: 50; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 54; upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[friendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 58
        -- upvalues: u24 (upval)
        return u24(a1, a2.responseBody.data)
    end

    v1[UserUpdated.name] = function(a1, a2) -- Line: 62; upvalues: UserModel (upval), Cryo (upval)
        assert((UserModel.isValid(a2.payload)))

        local join = Cryo.Dictionary.join
        local v1 = {}
        v1[a2.payload.username] = a2.payload.id

        return join(a1, v1)
    end

    v1[UserRemoved.name] = function(a1, a2) -- Line: 70; upvalues: Cryo (upval)
        assert(type(a2.payload.id) == "string", "Expected id to be a string")

        local v1 = nil

        for k, v in pairs(a1) do
            if v == a2.payload.id then
                v1 = k
                break
            end
        end

        if not v1 then
            return a1
        end

        local join = Cryo.Dictionary.join
        local v2 = {}
        v2[v1] = Cryo.None

        return join(a1, v2)
    end

    return createReducer(u25, v1)
end