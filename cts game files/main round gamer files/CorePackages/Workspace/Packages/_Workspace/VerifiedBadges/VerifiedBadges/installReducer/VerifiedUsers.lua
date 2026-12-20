-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.installReducer.VerifiedUsers
-- Decompile time: 56.40 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local Rodux = require(VerifiedBadges.Parent.Rodux)
local Cryo = require(VerifiedBadges.Parent.Cryo)
local dependencies = require(VerifiedBadges.dependencies)
local UsersNetworking = dependencies.UsersNetworking
local FriendsNetworking = dependencies.FriendsNetworking

local function u19(a1, a2) -- Line: 19; upvalues: Cryo (val); types: a1: table, a2: table
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = tostring(v.id)
        v2[v1] = if not v.hasVerifiedBadge then Cryo.None else true
    end

    return Cryo.Dictionary.join(a1, v2)
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[UsersNetworking.GetUserV2FromUserId.Succeeded.name] = function(a1, a2)
    -- Line: 30
    -- upvalues: u19 (val)
    -- types: a1: table
    return u19(
        a1,
        {a2.responseBody}
    )
end

v1[FriendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2)
    -- Line: 34
    -- upvalues: u19 (val)
    -- types: a1: table
    return u19(a1, a2.responseBody.data)
end

function v1.AddGameDetails(a1, a2) -- Line: 38; upvalues: Cryo (val); types: a1: table
    local hasVerifiedBadge, type, v1
    local v2 = {}

    for k, v in pairs(a2.gameDetails) do
        v1 = tostring(v.creator.id)
        type = v.creator.type
        hasVerifiedBadge = v.creator.hasVerifiedBadge

        if type == Enum.CreatorType.User.Name then
            v2[v1] = if not hasVerifiedBadge then Cryo.None else true
        end
    end

    return Cryo.Dictionary.join(a1, v2)
end

function v1.AddGameDetailsV2(a1, a2) -- Line: 54; upvalues: Cryo (val); types: a1: table
    local hasVerifiedBadge, type, v1
    local v2 = {}

    for k, v in pairs(a2.gameDetails) do
        v1 = tostring(v.creator.id)
        type = v.creator.type
        hasVerifiedBadge = v.creator.hasVerifiedBadge

        if type == Enum.CreatorType.User.Name then
            v2[v1] = if not hasVerifiedBadge then Cryo.None else true
        end
    end

    return Cryo.Dictionary.join(a1, v2)
end

function v1.SetAssetInfoFromCatalogItemAction(a1, a2) -- Line: 70; upvalues: Cryo (val); types: a1: table
    if a2.assetData.creatorType ~= Enum.CreatorType.User.Name then
        return a1
    end

    local v1 = tostring(a2.assetData.creatorTargetId)
    local creatorHasVerifiedBadge = a2.assetData.creatorHasVerifiedBadge
    local join = Cryo.Dictionary.join
    local v2 = {}
    v2[v1] = if not creatorHasVerifiedBadge then Cryo.None else true

    return join(a1, v2)
end

return createReducer(
    {},
    v1
)