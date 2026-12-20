-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.mapMarketplaceSurfaceToUnifiedLoggingSurface
-- Decompile time: 4.21 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local UnifiedEventEnums = require(Parent.UnifiedEventEnums)
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local MarketplaceSurfaceType = require(AvatarExperienceAnalytics.Enums.ImpressionEnums).MarketplaceSurfaceType
local u19 = {}
u19[MarketplaceSurfaceType.HOMEPAGE] = UnifiedLoggingSurface.CATALOG
u19[MarketplaceSurfaceType.SEARCH] = UnifiedLoggingSurface.SEARCH_RESULTS
u19[MarketplaceSurfaceType.ITEM_DETAIL] = UnifiedLoggingSurface.ITEM_DETAILS
u19[MarketplaceSurfaceType.COMMUNITY_PROFILE] = UnifiedLoggingSurface.COMMUNITY_PROFILE
u19[MarketplaceSurfaceType.USER_PROFILE] = UnifiedLoggingSurface.USER_PROFILE
u19[MarketplaceSurfaceType.DISCOVERY_HOMEPAGE] = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE
u19[MarketplaceSurfaceType.DISCOVERY_SEARCH_RESULTS] = UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS
u19[MarketplaceSurfaceType.USER_LIBRARY] = UnifiedLoggingSurface.USER_LIBRARY
local v1 = {}

for i, j in MarketplaceSurfaceType do
    v1[j] = true
end

local u47 = {}

for k, n in UnifiedEventEnums.MarketplaceUnifiedSurfaceNumbers do
    if not v1[n] then
        u47[n] = true
    end
end

return function(a1) -- Line: 56; upvalues: u19 (val), u47 (val), UnifiedEventEnums (val); types: a1: number?
    if a1 == nil then
        return nil
    end

    local v1 = u19[a1]

    if v1 ~= nil then
        return v1
    end

    if u47[a1] then
        return UnifiedEventEnums.toMarketplaceUnifiedSurface(a1)
    end

    return nil
end