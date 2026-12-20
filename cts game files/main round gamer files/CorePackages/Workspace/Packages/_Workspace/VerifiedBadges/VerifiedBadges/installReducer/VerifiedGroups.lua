-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.installReducer.VerifiedGroups
-- Decompile time: 30.82 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local Rodux = require(VerifiedBadges.Parent.Rodux)
local Cryo = require(VerifiedBadges.Parent.Cryo)

return Rodux.createReducer(
    {},
    {
        AddGameDetails = function(a1, a2) -- Line: 11; upvalues: Cryo (val); types: a1: table
            local hasVerifiedBadge, type, v1
            local v2 = {}

            for k, v in pairs(a2.gameDetails) do
                v1 = tostring(v.creator.id)
                type = v.creator.type
                hasVerifiedBadge = v.creator.hasVerifiedBadge

                if type == Enum.CreatorType.Group.Name then
                    v2[v1] = if not hasVerifiedBadge then Cryo.None else true
                end
            end

            return Cryo.Dictionary.join(a1, v2)
        end,
        AddGameDetailsV2 = function(a1, a2) -- Line: 27; upvalues: Cryo (val); types: a1: table
            local hasVerifiedBadge, type, v1
            local v2 = {}

            for k, v in pairs(a2.gameDetails) do
                v1 = tostring(v.creator.id)
                type = v.creator.type
                hasVerifiedBadge = v.creator.hasVerifiedBadge

                if type == Enum.CreatorType.Group.Name then
                    v2[v1] = if not hasVerifiedBadge then Cryo.None else true
                end
            end

            return Cryo.Dictionary.join(a1, v2)
        end,
        SetAssetInfoFromCatalogItemAction = function(a1, a2) -- Line: 41; upvalues: Cryo (val); types: a1: table
            if a2.assetData.creatorType ~= Enum.CreatorType.Group.Name then
                return a1
            end

            local v1 = tostring(a2.assetData.creatorTargetId)
            local creatorHasVerifiedBadge = a2.assetData.creatorHasVerifiedBadge
            local join = Cryo.Dictionary.join
            local v2 = {}
            v2[v1] = if not creatorHasVerifiedBadge then Cryo.None else true

            return join(a1, v2)
        end,
    }
)