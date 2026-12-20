-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.useUnifiedEventImpressionsReporter
-- Decompile time: 12.83 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local sendUnifiedEventLogForInstance = require(script.Parent.sendUnifiedEventLogForInstance)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)

require(Parent.AvatarExperienceModel)

local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local selectSearchKeyword = AvatarExperienceCommon.State.Selectors.selectSearchKeyword
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local mapAnalyticsMetadataFields = require(AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlags.FFlagAXUnifiedImpressionsOnThumbnail
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)

local function selectAnalyticsMetadata(a1) -- Line: 25; types: a1: table
    return a1.AvatarExperience.AnalyticsMetadata
end

return function(a1)
    -- Line: 31
    -- upvalues: useAvatarRoute (val), useSelectorSignal (val), selectSearchKeyword (val), selectAnalyticsMetadata (val)
    -- upvalues: React (val), AvatarScreenProperties (val), UnifiedEventLoggingUtils (val), UnifiedEventLogEnums (val)
    -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (val), UnifiedEventLogConstants (val), UnifiedLoggingSurface (val)
    -- upvalues: Cryo (val), FFlagAXUnifiedEventStrictPayloads (val), mapAnalyticsMetadataFields (val)
    -- upvalues: sendUnifiedEventLogForInstance (val)
    -- types: a1: string?
    local u2 = useAvatarRoute()
    local u5 = useSelectorSignal(selectSearchKeyword)
    local u8 = useSelectorSignal(selectAnalyticsMetadata)

    return React.useCallback(
        function(a1_2)
            -- Line: 37
            -- upvalues: AvatarScreenProperties (upval), u2 (val), UnifiedEventLoggingUtils (upval)
            -- upvalues: UnifiedEventLogEnums (upval), FFlagAXUnifiedImpressionsOnThumbnail (upval), a1 (val), u5 (val)
            -- upvalues: UnifiedEventLogConstants (upval), UnifiedLoggingSurface (upval), Cryo (upval)
            -- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), mapAnalyticsMetadataFields (upval), u8 (val)
            -- upvalues: sendUnifiedEventLogForInstance (upval)
            -- types: a1_2: table
            local v1, v2
            local visibleInstance = a1_2.visibleInstance
            local v3 = AvatarScreenProperties[u2.opaque.name]
            local v4 = nil
            local v5 = visibleInstance:GetAttributes()
            local v6 = nil
            local v7 = nil

            for i, j in v5, v6, v7 do
                if UnifiedEventLoggingUtils.isUnifiedLoggingAttribute(i)
                    and UnifiedEventLoggingUtils.getUnifiedLoggingFieldName(i) == "action" then
                    if j == UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_IMPRESSION then
                        v4 = true
                    end

                    if j ~= UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT
                        and j ~= UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK then
                        continue
                    end

                    return
                end
            end

            if FFlagAXUnifiedImpressionsOnThumbnail then
                v6 = AvatarScreenProperties
                v5 = v6[a1 or u2.opaque.name]
                v6 = {}
                local WIDGET_IMPRESSION = if not v4 then
                    UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION
                else
                    UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_IMPRESSION
                v6.action = WIDGET_IMPRESSION
                v6.keyword = u5(false)

                if visibleInstance:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface")
                    == nil then
                    v6.surface = if not v5 then
                        nil
                    else
                        if not v5.analyticsData then
                            nil
                        else
                            v5.analyticsData.unifiedLoggingSurface
                end

                local surface = v6.surface
                    or visibleInstance:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface")

                if surface ~= UnifiedLoggingSurface.SEARCH_RESULTS then
                    v6.keyword = nil
                end

                v1 = Cryo.Dictionary.join(
                    if not FFlagAXUnifiedEventStrictPayloads then u8(false) else mapAnalyticsMetadataFields(u8(false), true),
                    {selectedItemIndex = Cryo.None}
                )
                sendUnifiedEventLogForInstance(
                    visibleInstance,
                    Cryo.Dictionary.union(v1, v6),
                    {includeScreenSize = true, includeElementSizeAndPosition = true}
                )

                return
            end

            if FFlagAXUnifiedEventStrictPayloads then
                v5 = sendUnifiedEventLogForInstance
                local join_2 = Cryo.Dictionary.join
                v1 = mapAnalyticsMetadataFields(u8(false), true)
                v2 = {}
                local WIDGET_IMPRESSION_2 = if not v4 then
                    UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION
                else
                    UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_IMPRESSION
                v2.action = WIDGET_IMPRESSION_2
                v2.surface = if not v3 then
                    nil
                else
                    if not v3.analyticsData then nil else v3.analyticsData.unifiedLoggingSurface
                v2.keyword = u5(false)

                v5(
                    visibleInstance,
                    join_2(v1, v2),
                    {includeScreenSize = true, includeElementSizeAndPosition = true}
                )

                return
            end

            v5 = sendUnifiedEventLogForInstance
            local join_3 = Cryo.Dictionary.join
            v1 = u8(false)
            v2 = {}
            local WIDGET_IMPRESSION_3 = if not v4 then
                UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION
            else
                UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_IMPRESSION
            v2.action = WIDGET_IMPRESSION_3
            v2.surface = if not v3 then
                nil
            else
                if not v3.analyticsData then nil else v3.analyticsData.unifiedLoggingSurface
            v2.keyword = u5(false)

            v5(
                visibleInstance,
                join_3(v1, v2),
                {includeScreenSize = true, includeElementSizeAndPosition = true}
            )
        end,
        {u2, u5, u8, if not FFlagAXUnifiedImpressionsOnThumbnail then nil else a1}
    )
end