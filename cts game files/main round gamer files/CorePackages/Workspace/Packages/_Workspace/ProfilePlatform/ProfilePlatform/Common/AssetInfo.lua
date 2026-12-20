-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Common.AssetInfo
-- Decompile time: 5.44 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfileStoreShowLimitedResalePrice = require(ProfilePlatform.Flags.FFlagProfileStoreShowLimitedResalePrice)
local u18 = 0

local function v1() -- Line: 13; upvalues: u18 (ref)
    u18 = u18 + 1
    return (tostring(u18))
end

return {
    mock = function(a1, a2) -- Line: 52; upvalues: u18 (ref), Enums (val); types: a2: string?
        local v1 = {}
        local v2 = tostring(a1)

        if not v2 then
            u18 = u18 + 1
            v2 = tostring(u18)
        end

        v1.id = v2
        v1.assetType = "0"
        v1.itemType = a2 or Enums.ItemTypes.Asset
        v1.name = ""

        return v1
    end,
    fromAsset = function(a1)
        -- Line: 67
        -- upvalues: FFlagSocialEnableProfileInspectAndBuy (val), FFlagProfileStoreShowLimitedResalePrice (val)
        local v1 = {id = tostring(a1.id)}
        v1.assetType = tostring(a1.assetType or a1.bundleType)
        v1.itemType = a1.itemType
        v1.name = a1.name
        v1.price = a1.price
        v1.lowestResalePrice = a1.lowestResalePrice
        v1.isOffSale = a1.isOffSale
        v1.favoriteCount = a1.favoriteCount

        if FFlagSocialEnableProfileInspectAndBuy then
            v1.creatorName = a1.creatorName
            v1.creatorHasVerifiedBadge = a1.creatorHasVerifiedBadge
            v1.collectibleItemId = a1.collectibleItemId
            v1.owned = a1.owned
            v1.bundledItems = a1.bundledItems
            v1.taxonomyName = if not a1.taxonomy then
                nil
            else
                if not (#a1.taxonomy > 0) then nil else a1.taxonomy[1].taxonomyName
        end

        if FFlagProfileStoreShowLimitedResalePrice then
            v1.hasResellers = a1.hasResellers
            v1.unitsAvailableForConsumption = a1.unitsAvailableForConsumption
            v1.itemRestrictions = a1.itemRestrictions
        end

        return v1
    end,
}