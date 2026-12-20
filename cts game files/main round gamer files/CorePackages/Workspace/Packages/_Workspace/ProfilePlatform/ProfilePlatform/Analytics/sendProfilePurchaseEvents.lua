-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Analytics.sendProfilePurchaseEvents
-- Decompile time: 8.79 ms

local v1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.AvatarExperienceModel)

local Enums = require(ProfilePlatform.Common.Enums)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local sendPassthroughUnifiedEventLog = AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedEventEnums = AvatarExperienceAnalytics.UnifiedEventEnums
local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface

return function(a1, a2, a3)
    -- Line: 43
    -- upvalues: Enums (val), UnifiedLoggingSurface (val), FFlagAXUnifiedEventStrictPayloads (val)
    -- upvalues: sendPassthroughUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedEventEnums (val)
    -- upvalues: sendUnifiedEventLog (val)
    -- types: a2: table
    local BUNDLE, BUNDLE_2, v1, v2
    local COMMUNITY_PROFILE = if a3 ~= Enums.ProfileTypes.Community then
        UnifiedLoggingSurface.USER_PROFILE
    else
        UnifiedLoggingSurface.COMMUNITY_PROFILE
    local v3 = nil
    local v4 = nil

    for i, j in a2, v3, v4 do
        v2 = j.itemType == Enums.ItemTypes.Bundle

        if not FFlagAXUnifiedEventStrictPayloads then
            v1 = {action = v5, surface = COMMUNITY_PROFILE, itemId = j.itemId}
            BUNDLE_2 = if not v2 then
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
            else
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
            v1.itemType = BUNDLE_2
            v1.assetType = if v2 then nil else j.itemSubType
            v1.bundleType = if not v2 then nil else j.itemSubType
            v1.organicItemPrice = j.priceInRobux

            sendUnifiedEventLog(v1)
        else
            v1 = {action = v5, surface = COMMUNITY_PROFILE, itemId = j.itemId}
            BUNDLE = if not v2 then
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
            else
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
            v1.itemType = BUNDLE
            v1.assetType = if v2 then nil else UnifiedEventEnums.toAssetType(j.itemSubType)
            v1.bundleType = if not v2 then
                nil
            else
                UnifiedEventEnums.toMarketplaceBundleType(j.itemSubType)
            v1.organicItemPrice = j.priceInRobux

            sendPassthroughUnifiedEventLog(v1)
        end
    end
end