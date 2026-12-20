-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerIconInfo
-- Decompile time: 3.00 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayer = require(Actions.AddPlayer)
local RemovePlayer = require(Actions.RemovePlayer)
local SetPlayerSpecialGroupIcon = require(Actions.SetPlayerSpecialGroupIcon)
local SetPlayerIsCreator = require(Actions.SetPlayerIsCreator)
local SetPlayerAvatarIcon = require(Actions.SetPlayerAvatarIcon)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddPlayer.name] = function(a1, a2) -- Line: 15; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    local userId = a2.userId
    local v2 = {}
    local v3 = false

    if game.CreatorType == Enum.CreatorType.User then
        v3 = a2.userId == game.CreatorId
    end

    v2.isPlaceOwner = v3
    v1[userId] = v2

    return join(a1, v1)
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = Cryo.None

    return join(a1, v1)
end

v1[SetPlayerAvatarIcon.name] = function(a1, a2) -- Line: 31; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isPlaceOwner = a1[a2.userId].isPlaceOwner,
        avatarIcon = a2.avatarIcon,
        specialGroupIcon = a1[a2.userId].specialGroupIcon,
    }

    return join(a1, v1)
end

v1[SetPlayerIsCreator.name] = function(a1, a2) -- Line: 41; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isPlaceOwner = a2.isCreator,
        avatarIcon = a1[a2.userId].avatarIcon,
        specialGroupIcon = a1[a2.userId].specialGroupIcon,
    }

    return join(a1, v1)
end

v1[SetPlayerSpecialGroupIcon.name] = function(a1, a2) -- Line: 51; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = {
        isPlaceOwner = a1[a2.userId].isPlaceOwner,
        avatarIcon = a1[a2.userId].avatarIcon,
        specialGroupIcon = a2.specialGroupIcon,
    }

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))