-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.TagBasedImpressionsDetector
-- Decompile time: 21.65 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local CollectionService = game:GetService("CollectionService")
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local AvatarExperienceScreenSizeImpressionsDetector = require(script.Parent.AvatarExperienceScreenSizeImpressionsDetector)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local sendUnifiedEventLogForInstance = require(script.Parent.sendUnifiedEventLogForInstance)
local SeenImpressionsStore = require(script.Parent.Store.SeenImpressionsStore)
local UnifiedImpressions = SeenImpressionsStore.Category.UnifiedImpressions
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)

require(Parent.AvatarExperienceModel)

local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local selectSearchKeyword = AvatarExperienceCommon.State.Selectors.selectSearchKeyword
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXItemDetailsIxpExposure = AvatarExperienceFlags.FFlagAXItemDetailsIxpExposure
local FFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlags.FFlagAXUnifiedImpressionsOnThumbnail
local FFlagAXCatalogUseViewRecycler = AvatarExperienceFlags.FFlagAXCatalogUseViewRecycler
local ViewRecyclerImpressionsUtils = require(script.Parent.Utils.ViewRecyclerImpressionsUtils)

local function AnalyticsMetadataSelector(a1) -- Line: 41; types: a1: table
    return a1.AvatarExperience.AnalyticsMetadata
end

local function getImpressionDedupKey(a1)
    -- Line: 47
    -- upvalues: UnifiedEventLogConstants (val), FFlagAXCatalogUseViewRecycler (val), ViewRecyclerImpressionsUtils (val)
    -- types: a1: userdata
    local ATTRIBUTE_PREFIX = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
    local Attribute = a1:GetAttribute(ATTRIBUTE_PREFIX .. "widgetId")
    local Attribute_2 = a1:GetAttribute(ATTRIBUTE_PREFIX .. "itemId")

    if Attribute_2 ~= nil then
        return string.format("item|%s|%s|%s|%s|%s", tostring(Attribute), tostring(Attribute_2), tostring((a1:GetAttribute(ATTRIBUTE_PREFIX .. "gridPositionRow"))), tostring((a1:GetAttribute(ATTRIBUTE_PREFIX .. "gridPositionColumn"))), (tostring((a1:GetAttribute(ATTRIBUTE_PREFIX .. "itemPosition")))))
    end

    if Attribute ~= nil then
        return "widget|" .. tostring(Attribute)
    end

    if FFlagAXCatalogUseViewRecycler then
        local v1 = ViewRecyclerImpressionsUtils.getRowRelativeName(a1)

        if v1 ~= nil then
            return v1
        end
    end

    return a1:GetFullName()
end

return function(a1)
    -- Line: 72
    -- upvalues: FFlagAXItemDetailsIxpExposure (val), useAvatarRoute (val), useSelectorSignal (val)
    -- upvalues: selectSearchKeyword (val), AnalyticsMetadataSelector (val), React (val)
    -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (val), UnifiedEventLogConstants (val), SeenImpressionsStore (val)
    -- upvalues: UnifiedImpressions (val), getImpressionDedupKey (val), AvatarScreenProperties (val)
    -- upvalues: sendUnifiedEventLogForInstance (val), Cryo (val), UnifiedEventLogEnums (val), CollectionService (val)
    -- upvalues: AvatarExperienceScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local u7 = nil
    local u11 = nil
    local u15 = nil

    if not FFlagAXItemDetailsIxpExposure then
        u7 = useAvatarRoute()
        u11 = useSelectorSignal(selectSearchKeyword)
        u15 = useSelectorSignal(AnalyticsMetadataSelector)
    end

    local u19 = React.useRef({})
    local u26 = nil

    if FFlagAXItemDetailsIxpExposure then
        u26 = React.useRef({})
    end

    local v1 = React.useCallback(
        function(a1)
            -- Line: 88
            -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), UnifiedEventLogConstants (upval)
            -- upvalues: SeenImpressionsStore (upval), UnifiedImpressions (upval), getImpressionDedupKey (upval)
            -- upvalues: u19 (val)
            if not FFlagAXUnifiedImpressionsOnThumbnail then
                return not u19.current[a1:GetFullName()]
            end

            if a1:GetAttribute(UnifiedEventLogConstants.SKIP_IMPRESSION_DETECTION) then
                return false
            end

            return not SeenImpressionsStore.hasSeen(UnifiedImpressions, getImpressionDedupKey(a1))
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = if not FFlagAXItemDetailsIxpExposure then {u7, u11, u15} else {a1.extensions}
    local v3 = useCallback_2(
        function(a1_2)
            -- Line: 99
            -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), SeenImpressionsStore (upval)
            -- upvalues: UnifiedImpressions (upval), getImpressionDedupKey (upval), u19 (val)
            -- upvalues: FFlagAXItemDetailsIxpExposure (upval), u26 (ref), AvatarScreenProperties (upval), u7 (ref)
            -- upvalues: sendUnifiedEventLogForInstance (upval), Cryo (upval), u15 (ref), UnifiedEventLogEnums (upval)
            -- upvalues: u11 (ref), a1 (val)
            local join, v1, v2, v3, v4, v5
            local v6 = {}
            local v7 = nil
            local v8 = nil

            for i, j in a1_2, v7, v8 do
                local FullName = j:GetFullName()

                if not (if not FFlagAXUnifiedImpressionsOnThumbnail then
                    u19.current[FullName]
                else
                    SeenImpressionsStore.hasSeen(UnifiedImpressions, getImpressionDedupKey(j))) then
                    if not FFlagAXItemDetailsIxpExposure then
                        v5 = AvatarScreenProperties[u7.current.name]
                        v1 = sendUnifiedEventLogForInstance
                        join = Cryo.Dictionary.join
                        v3 = u15(false)
                        v4 = {
                            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION,
                        }
                        v4.surface = if not v5 then
                            nil
                        else
                            if not v5.analyticsData then
                                nil
                            else
                                v5.analyticsData.unifiedLoggingSurface
                        v4.keyword = u11(false)
                        v2 = join(v3, v4)

                        v1(
                            j,
                            v2,
                            {includeScreenSize = true, includeElementSizeAndPosition = true}
                        )
                    else
                        v6[FullName] = j

                        if not FFlagAXUnifiedImpressionsOnThumbnail and not u26.current[FullName] then
                            u26.current[FullName] = (j.AncestryChanged:Connect(function()
                                -- Line: 119
                                -- upvalues: j (val), u19 (upval), FullName (val), u26 (upval)
                                if not j.Parent then
                                    u19.current[FullName] = nil

                                    if u26.current[FullName] then
                                        u26.current[FullName]:Disconnect()

                                        u26.current[FullName] = nil
                                    end
                                end
                            end))
                        end
                    end

                    if not FFlagAXUnifiedImpressionsOnThumbnail then
                        u19.current[FullName] = true
                    else
                        SeenImpressionsStore.markSeen(UnifiedImpressions, getImpressionDedupKey(j))
                    end
                end
            end

            if FFlagAXItemDetailsIxpExposure and next(v6) and a1.extensions then
                v7 = nil
                v8 = nil

                for k, n in v6, v7, v8 do
                    for m, i5 in a1.extensions do
                        i5({visibleInstance = n})
                    end
                end
            end
        end,
        v2
    )

    if FFlagAXItemDetailsIxpExposure then
        React.useEffect(
            function() -- Line: 175; upvalues: u26 (ref)
                return function() -- Line: 176; upvalues: u26 (upval)
                    for i, j in u26.current do
                        if j then
                            j:Disconnect()
                        end
                    end

                    u26.current = {}
                end
            end,
            {}
        )
    end

    return (React.createElement(
        AvatarExperienceScreenSizeImpressionsDetector,
        {
            parentRef = a1.parentRef,
            pageFilter = a1.pageFilter,
            onRequestImpressionsSignal = a1.requestImpressionsSignal,
            filterImpressionFunc = v1,
            onImpressionsDetected = v3,
            collectObjectsFunc = React.useCallback(
                function(a1)
                    -- Line: 187
                    -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), CollectionService (upval)
                    -- upvalues: UnifiedEventLogConstants (upval)
                    if not FFlagAXUnifiedImpressionsOnThumbnail then
                        return CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME)
                    end

                    local Tagged = CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME)

                    if not a1 then
                        return Tagged
                    end

                    local v1 = {}

                    for i, j in Tagged do
                        if j:IsDescendantOf(a1) then
                            table.insert(v1, j)
                        end
                    end

                    return v1
                end,
                {}
            ),
        }
    ))
end