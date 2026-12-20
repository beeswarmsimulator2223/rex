-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerRelationship
-- Decompile time: 3.69 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayer = require(Actions.AddPlayer)
local RemovePlayer = require(Actions.RemovePlayer)
local SetPlayerIsBlocked = require(Actions.SetPlayerIsBlocked)
local SetPlayerFollowRelationship = require(Actions.SetPlayerFollowRelationship)
local SetPlayerFriendStatus = require(Actions.SetPlayerFriendStatus)
local SetPlayerIsFollowing = require(Actions.SetPlayerIsFollowing)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddPlayer.name] = function(a1, a2) -- Line: 16; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isBlocked = false,
        isFollowing = false,
        isFollower = false,
        friendStatus = Enum.FriendStatus.Unknown,
    }

    return join(a1, v1)
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 27; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = Cryo.None

    return join(a1, v1)
end

v1[SetPlayerIsBlocked.name] = function(a1, a2) -- Line: 33; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isBlocked = a2.isBlocked,
        friendStatus = a1[a2.userId].friendStatus,
        isFollowing = a1[a2.userId].isFollowing,
        isFollower = a1[a2.userId].isFollower,
    }

    return join(a1, v1)
end

v1[SetPlayerFollowRelationship.name] = function(a1, a2) -- Line: 44; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isBlocked = a1[a2.userId].isBlocked,
        friendStatus = a1[a2.userId].friendStatus,
        isFollowing = a2.isFollowing,
        isFollower = a2.isFollower,
    }

    return join(a1, v1)
end

v1[SetPlayerIsFollowing.name] = function(a1, a2) -- Line: 55; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isBlocked = a1[a2.userId].isBlocked,
        friendStatus = a1[a2.userId].friendStatus,
        isFollowing = a2.isFollowing,
        isFollower = a1[a2.userId].isFollower,
    }

    return join(a1, v1)
end

v1[SetPlayerFriendStatus.name] = function(a1, a2) -- Line: 66; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isBlocked = a1[a2.userId].isBlocked,
        friendStatus = a2.friendStatus,
        isFollowing = a1[a2.userId].isFollowing,
        isFollower = a1[a2.userId].isFollower,
    }

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))