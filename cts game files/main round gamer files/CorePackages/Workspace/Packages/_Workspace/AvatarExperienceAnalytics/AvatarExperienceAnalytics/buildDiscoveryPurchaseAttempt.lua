-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.buildDiscoveryPurchaseAttempt
-- Decompile time: 4.89 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local mutedError = require(Parent.Loggers).mutedError
local sendAXCounterV2 = require(script.Parent.sendAXCounterV2)

require(script.Parent.Generated.UnifiedEventTypes)

local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary

require(Parent.UnifiedEventEnums)

return function(a1)
    -- Line: 35
    -- upvalues: UnifiedLoggingSurface (val), FFlagUserLibrary (val), mutedError (val), sendAXCounterV2 (val)
    -- upvalues: UnifiedEventLogEnums (val), FFlagAXUnifiedEventStrictPayloads (val)
    -- types: a1: table
    local surface = a1.surface
    local v1 = true

    if surface ~= UnifiedLoggingSurface.DISCOVERY_HOMEPAGE then
        v1 = true

        if surface ~= UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS then
            v1 = FFlagUserLibrary and surface == UnifiedLoggingSurface.USER_LIBRARY
        end
    end

    if v1 and not a1.hasWidgetAttribution then
        local v2

        if a1.itemId == nil then
            v2 = {
                reason = "missingItemId",
                surface = tostring(surface),
                itemType = tostring(a1.itemType),
                assetType = tostring(a1.assetType),
                bundleType = tostring(a1.bundleType),
                hasItemPrice = tostring(a1.itemPrice ~= nil),
            }
            mutedError("buildDiscoveryPurchaseAttempt: dropped discovery PURCHASE_ATTEMPT with no itemId", v2)
            sendAXCounterV2("DiscoveryPurchaseAttemptDropped", v2)

            return nil
        end

        v2 = {action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT}
        local itemId_2 = if not FFlagAXUnifiedEventStrictPayloads then
            a1.itemId
        else
            tostring(a1.itemId)
        v2.itemId = itemId_2
        v2.itemType = a1.itemType
        v2.surface = if not FFlagAXUnifiedEventStrictPayloads then
            surface
        else
            surface or UnifiedLoggingSurface.UNDEFINED_SURFACE
        v2.organicItemPrice = a1.itemPrice
        v2.assetType = a1.assetType
        v2.bundleType = a1.bundleType
        v2.cartId = a1.cartId
        v2.category = a1.category

        return v2
    end

    return nil
end