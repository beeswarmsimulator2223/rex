-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Thunks.PurchaseItemsSuccessThunk
-- Decompile time: 7.52 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local mutedError = require(Parent.Loggers).mutedError
local PurchaseItemsSuccess = require(AvatarExperienceCatalog.State.Actions.PurchaseItemsSuccess)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local UnifiedSelectionListStore = AvatarExperienceAnalytics.Store.UnifiedSelectionListStore
local sendUnifiedEventsForMultiItemShopping = AvatarExperienceAnalytics.sendUnifiedEventsForMultiItemShopping
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local getUnifiedEventsForMIS = AvatarExperienceAnalytics.Utils.getUnifiedEventsForMIS
local CartIdService = AvatarExperienceAnalytics.Lib.CartIdService
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAXMISSaveWearFix = AvatarExperienceFlags.FFlagAXMISSaveWearFix
local FFlagAXBackgroundsCustomizeHydration = AvatarExperienceFlags.FFlagAXBackgroundsCustomizeHydration
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local ApplyProfileConfiguration = (require(Parent.AvatarExperienceRodux)).Actions.ApplyProfileConfiguration
local AvatarBackground = AvatarExperienceCommon.Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground

local function maybeApplyPurchasedBackground(a1, a2)
    -- Line: 33
    -- upvalues: AvatarBackground (val), ApplyProfileConfiguration (val)
    -- types: a2: table
    local v1 = nil

    for i, j in a2 do
        if j.assetTypeId == AvatarBackground then
            v1 = tonumber(j.assetId)
        end
    end

    if v1 then
        a1:dispatch(
            (ApplyProfileConfiguration({BackgroundAssetId = v1}))
        )
    end
end

local FFlagSignalsNavP3gAvatarExperience = require(Parent.SharedFlags).FFlagSignalsNavP3gAvatarExperience
local GetLegacyNavigationStore = (require(Parent.NavigationRodux)).GetLegacyNavigationStore

if FFlagAXMISEnableMultiShoppingUnifiedEvents then
    return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
        -- Line: 49
        -- upvalues: FFlagSignalsNavP3gAvatarExperience (val), GetLegacyNavigationStore (val)
        -- upvalues: AvatarScreenProperties (val), getUnifiedEventsForMIS (val), UnifiedEventLogEnums (val)
        -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), sendUnifiedEventsForMultiItemShopping (val)
        -- upvalues: mutedError (val), CartIdService (val), UnifiedSelectionListStore (val), FFlagAXMISSaveWearFix (val)
        -- upvalues: PurchaseItemsSuccess (val), FFlagAXBackgroundsCustomizeHydration (val)
        -- upvalues: maybeApplyPurchasedBackground (val)
        -- types: a12: function?
        return function(a1_2, a2_2)
            -- Line: 63
            -- upvalues: FFlagSignalsNavP3gAvatarExperience (upval), GetLegacyNavigationStore (upval)
            -- upvalues: AvatarScreenProperties (upval), a10 (val), a11 (val), getUnifiedEventsForMIS (upval), a1 (val)
            -- upvalues: a7 (val), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval)
            -- upvalues: sendUnifiedEventsForMultiItemShopping (upval), mutedError (upval), CartIdService (upval)
            -- upvalues: UnifiedSelectionListStore (upval), FFlagAXMISSaveWearFix (upval), a12 (val), a5 (ref), a8 (val)
            -- upvalues: PurchaseItemsSuccess (upval), a2 (val), a3 (val), a9 (val), a4 (val), a6 (val)
            -- upvalues: FFlagAXBackgroundsCustomizeHydration (upval), maybeApplyPurchasedBackground (upval)
            local v1, v2
            local u4 = a1_2:getState()

            if not FFlagSignalsNavP3gAvatarExperience then
                v1 = u4.Navigation
                    and u4.Navigation.currentRoute
                        and u4.Navigation.currentRoute.routeName
            else
                v2 = GetLegacyNavigationStore(false).getCurrentRoute(false)
                v1 = v2 and v2.routeName
            end

            v2 = AvatarScreenProperties[v1]
            local unifiedLoggingSurface = if not v2 then
                nil
            else
                if not v2.analyticsData then nil else v2.analyticsData.unifiedLoggingSurface

            if not pcall(function()
                -- Line: 81
                -- upvalues: a10 (upval), u4 (val), a11 (upval), getUnifiedEventsForMIS (upval), a1 (upval), a7 (upval)
                -- upvalues: UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval)
                -- upvalues: unifiedLoggingSurface (val), sendUnifiedEventsForMultiItemShopping (upval)
                local LookAnalyticsInfo, MakeupLookAnalyticsInfo, v1, v2, v3

                if a10 then
                    if u4.AvatarExperience.AvatarScene.OutfitTryOn.LookAnalyticsInfo == nil then
                        v1 = true
                    else
                        v1 = false
                    end

                    a10.isOrganicLook = v1
                end

                if a11 then
                    if u4.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookAnalyticsInfo == nil then
                        v1 = true
                    else
                        v1 = false
                    end

                    a11.isOrganicLook = v1
                end

                local v4 = getUnifiedEventsForMIS
                local PURCHASE_SUCCESS = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS

                if not FFlagAXUnifiedEventStrictPayloads then
                    v3 = nil
                else
                    v3 = unifiedLoggingSurface
                end

                if not FFlagAXUnifiedEventStrictPayloads then
                    LookAnalyticsInfo = nil
                else
                    LookAnalyticsInfo = u4.AvatarExperience.AvatarScene.OutfitTryOn.LookAnalyticsInfo
                end

                if not FFlagAXUnifiedEventStrictPayloads then
                    MakeupLookAnalyticsInfo = nil
                else
                    MakeupLookAnalyticsInfo = u4.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookAnalyticsInfo
                end

                v4, v1 = v4(a1, a7, a10, a11, PURCHASE_SUCCESS, v3, LookAnalyticsInfo, MakeupLookAnalyticsInfo)
                local v5 = sendUnifiedEventsForMultiItemShopping

                if not FFlagAXUnifiedEventStrictPayloads then
                    v2 = nil
                else
                    v2 = v1
                end

                v5(v4, unifiedLoggingSurface, v2)
            end) then
                mutedError("Failed to send unified events for multi-item shopping purchase success")
            end

            CartIdService.refreshCartId()
            UnifiedSelectionListStore.clearSelectionList()

            local v3 = if not FFlagAXMISSaveWearFix then nil else if not a12 then nil else a12(u4, a7)
            local v4 = {}

            if FFlagAXMISSaveWearFix and v3 then
                local v5

                for i, j in v3:GetChildren() do
                    if j:IsA("MakeupDescription") then
                        v5 = tostring(j.assetId)
                        v4[v5] = j.order
                    end
                end
            end

            if a5 == nil then
                local v6 = a8(u4, a7)
                a5 = if not v6 then nil else v6.scales
            end

            a1_2:dispatch(
                (PurchaseItemsSuccess({
                    items = a1,
                    equippableAssets = a2,
                    replaceAllEquippedAssets = a3,
                    shouldClearEquippedMakeup = if not FFlagAXMISSaveWearFix then nil else a9,
                    bodyColor3s = a4,
                    bodyScales = a5,
                    bodyPartColorRangeIds = a6,
                    makeupAssetsOnHumanoid = if not FFlagAXMISSaveWearFix then nil else v4,
                }))
            )

            if FFlagAXBackgroundsCustomizeHydration then
                maybeApplyPurchasedBackground(a1_2, a2)
            end
        end
    end
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 166
    -- upvalues: PurchaseItemsSuccess (val), FFlagAXBackgroundsCustomizeHydration (val)
    -- upvalues: maybeApplyPurchasedBackground (val)
    return function(a1_2, a2_2)
        -- Line: 177
        -- upvalues: a5 (ref), a8 (val), a7 (val), PurchaseItemsSuccess (upval), a1 (val), a2 (val), a3 (val), a9 (val)
        -- upvalues: a4 (val), a6 (val), FFlagAXBackgroundsCustomizeHydration (upval)
        -- upvalues: maybeApplyPurchasedBackground (upval)
        local v1 = a1_2:getState()

        if a5 == nil then
            local v2 = a8(v1, a7)
            a5 = if not v2 then nil else v2.scales
        end

        a1_2:dispatch(
            (PurchaseItemsSuccess({
                items = a1,
                equippableAssets = a2,
                replaceAllEquippedAssets = a3,
                shouldClearEquippedMakeup = a9,
                bodyColor3s = a4,
                bodyScales = a5,
                bodyPartColorRangeIds = a6,
            }))
        )

        if FFlagAXBackgroundsCustomizeHydration then
            maybeApplyPurchasedBackground(a1_2, a2)
        end
    end
end