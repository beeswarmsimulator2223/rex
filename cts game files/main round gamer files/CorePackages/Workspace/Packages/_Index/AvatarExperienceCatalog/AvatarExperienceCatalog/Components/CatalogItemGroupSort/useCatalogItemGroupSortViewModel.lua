-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemGroupSort.useCatalogItemGroupSortViewModel
-- Decompile time: 10.55 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(Parent.AvatarExperienceCommon)

local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local UnifiedEventLogEnums = (require(Parent.AvatarExperienceAnalytics)).UnifiedEventLogEnums
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogItemInformationPopover = AvatarExperienceFlags.FFlagAXCatalogItemInformationPopover
local FFlagAXDeferLookImpressionsForHydration = AvatarExperienceFlags.FFlagAXDeferLookImpressionsForHydration
local FFlagAXSduiSortSessionImpressionDedup = AvatarExperienceFlags.FFlagAXSduiSortSessionImpressionDedup
local FFlagAXSduiSeeAllClickLogging = AvatarExperienceFlags.FFlagAXSduiSeeAllClickLogging
local FFlagAXSduiSponsoredItemClickTracking = AvatarExperienceFlags.FFlagAXSduiSponsoredItemClickTracking
local FFlagAXWidgetTileRemoveUnusedProps = AvatarExperienceFlags.FFlagAXWidgetTileRemoveUnusedProps
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local WidgetConstants = require(AvatarExperienceCatalog.WidgetConstants)
local getFooterVisibilityFromItemFooters = require(AvatarExperienceCatalog.Utils.getFooterVisibilityFromItemFooters)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local selectHydratedLookType = require(AvatarExperienceCatalog.State.Selectors.selectHydratedLookType)
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)
local useOnRequestImpressionsSignal = require(script.Parent.Parent.Hooks.useOnRequestImpressionsSignal)
local useHydrateCatalogSortOnDemandEffect = require(script.Parent.Parent.Hooks.useHydrateCatalogSortOnDemandEffect)
local useAddUnifiedLoggingToCatalogSortEffect = require(script.Parent.Parent.Hooks.useAddUnifiedLoggingToCatalogSortEffect)
local useFirstSeenImpressionFilter = require(script.Parent.Parent.Hooks.useFirstSeenImpressionFilter)
local useSessionSeenImpressionFilter = require(script.Parent.Parent.Hooks.useSessionSeenImpressionFilter)
local useDeferLooksWithoutHydrationFilter = require(script.Parent.Parent.Hooks.useDeferLooksWithoutHydrationFilter)
local useComposedImpressionFilter = require(script.Parent.Parent.Hooks.useComposedImpressionFilter)
local useOnCatalogSortImpressionsDetectedCallback = require(script.Parent.Parent.Hooks.useOnCatalogSortImpressionsDetectedCallback)
local useOpenInformationPopover = require(script.Parent.Parent.Hooks.useOpenInformationPopover)
local useCatalogSortSeeAllLogging = require(script.Parent.Parent.Hooks.useCatalogSortSeeAllLogging)

require(script.Parent.CatalogItemGroupSortView)

local function computeItemWidth(a1, a2, a3) -- Line: 113; types: a1: number, a2: number, a3: number
    local v1
    return (math.floor((math.max(0, a1 - ((if not (a2 > 0) then 1 else a2) - 1) * a3)) / v1))
end

return function(a1)
    -- Line: 120
    -- upvalues: useCatalogPageMonolithDependencies (val), useTokens (val), React (val)
    -- upvalues: useOnRequestImpressionsSignal (val), FFlagAXSduiSeeAllClickLogging (val)
    -- upvalues: useCatalogSortSeeAllLogging (val), useFirstSeenImpressionFilter (val)
    -- upvalues: FFlagAXSduiSortSessionImpressionDedup (val), useSessionSeenImpressionFilter (val)
    -- upvalues: useDeferLooksWithoutHydrationFilter (val), useComposedImpressionFilter (val)
    -- upvalues: FFlagAXDeferLookImpressionsForHydration (val), useStore (val)
    -- upvalues: useHydrateCatalogSortOnDemandEffect (val), useLocalization (val)
    -- upvalues: FFlagAXCatalogItemInformationPopover (val), useOpenInformationPopover (val)
    -- upvalues: getFooterVisibilityFromItemFooters (val), UnifiedEventLogEnums (val)
    -- upvalues: useAddUnifiedLoggingToCatalogSortEffect (val), ItemTypeEnum (val), selectHydratedLookType (val)
    -- upvalues: Cryo (val), WidgetConstants (val), FFlagAXWidgetTileRemoveUnusedProps (val)
    -- upvalues: FFlagAXSduiSponsoredItemClickTracking (val), useOnCatalogSortImpressionsDetectedCallback (val)
    -- types: a1: table
    local v1
    local WidgetTileWithImpressionsTagging = useCatalogPageMonolithDependencies().WidgetTileWithImpressionsTagging
    local v2 = useTokens()
    local widgetInfo = a1.widgetInfo
    local widgetConfiguration = a1.widgetConfiguration
    local itemsPerRow = a1.itemsPerRow
    local u10 = a1.rowCount or 1
    local v3 = React.useRef(nil)
    local v4 = useOnRequestImpressionsSignal()
    local v5 = nil
    local v6 = nil

    if FFlagAXSduiSeeAllClickLogging then
        local v7, v8 = useCatalogSortSeeAllLogging(a1.onSeeAll, a1.widgetAnalyticsInfo)
        v5 = v7
        v6 = v8
    end

    local id = widgetInfo and widgetInfo.id or ""
    local u34 = "WIDGET_ITEM_GROUP" .. "_" .. id
    local v9 = useFirstSeenImpressionFilter(id)

    if FFlagAXSduiSortSessionImpressionDedup then
        v9 = useSessionSeenImpressionFilter(id)
    end

    local v10 = useComposedImpressionFilter({useDeferLooksWithoutHydrationFilter(widgetInfo), v9})
    local u63 = React.useMemo(
        function() -- Line: 175; upvalues: React (upval)
            return (setmetatable(
                {},
                {
                    __index = function(a1, a2) -- Line: 177; upvalues: React (upval)
                        local v1 = React.createRef()
                        rawset(a1, a2, v1)

                        return v1
                    end,
                }
            ))
        end,
        {}
    )
    local u65 = useStore()
    local Medium = v2.Gap.Medium
    local u100 = math.floor((math.max(0, (a1.rowWidth or 0) - ((if not (itemsPerRow > 0) then 1 else itemsPerRow) - 1) * Medium)) / v1)

    useHydrateCatalogSortOnDemandEffect(widgetInfo, widgetConfiguration, itemsPerRow)

    local v11 = {
        widgetTitle = if not widgetInfo then
            nil
        else
            if not widgetInfo.template then nil else widgetInfo.template.title,
    }
    v11.widgetDescription = if not widgetInfo then
        nil
    else
        if not widgetInfo.template then nil else widgetInfo.template.description
    v1 = useLocalization(v11)
    local widgetTitle = nil
    local widgetDescription = nil
    local informationPopoverText = nil

    if widgetInfo and widgetInfo.template then
        widgetTitle = if not widgetInfo.template.title then
            widgetInfo.template.localizedTitle
        else
            v1.widgetTitle
        widgetDescription = if not widgetInfo.template.description then
            widgetInfo.template.localizedDescription
        else
            v1.widgetDescription

        if FFlagAXCatalogItemInformationPopover then
            informationPopoverText = widgetInfo.template.informationPopoverText
        end
    end

    local v12 = nil

    if FFlagAXCatalogItemInformationPopover then
        v12 = useOpenInformationPopover(widgetTitle, informationPopoverText)
    end

    local u182 = getFooterVisibilityFromItemFooters(if not widgetInfo then nil else if not widgetInfo.template then nil else widgetInfo.template.itemFooters)
    local ITEM_GROUP = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP

    useAddUnifiedLoggingToCatalogSortEffect({
        containerRef = v3,
        widgetInfo = widgetInfo,
        widgetAnalyticsInfo = a1.widgetAnalyticsInfo,
        widgetRow = a1.widgetRow,
        uiTreatmentType = ITEM_GROUP,
        seeAllRef = if not FFlagAXSduiSeeAllClickLogging then nil else v5,
        seeAllCallback = if not FFlagAXSduiSeeAllClickLogging then nil else a1.onSeeAll,
    })

    local function buildPerTileAnalyticsInfo(a1_2, a2)
        -- Line: 232
        -- upvalues: FFlagAXDeferLookImpressionsForHydration (upval), ItemTypeEnum (upval)
        -- upvalues: selectHydratedLookType (upval), u65 (val), Cryo (upval), a1 (val), widgetInfo (val)
        -- upvalues: ITEM_GROUP (val)
        -- types: a2: number
        local v1 = nil

        if not FFlagAXDeferLookImpressionsForHydration and a1_2.type == ItemTypeEnum.Look then
            v1 = selectHydratedLookType(u65:getState(), a1_2.id)
        end

        return Cryo.Dictionary.join(
            a1.widgetAnalyticsInfo,
            {
                itemPosition = a2,
                itemId = a1_2.id,
                itemType = a1_2.type,
                lookType = v1,
                themeId = widgetInfo and widgetInfo.tagId,
                gridPositionRow = a1.widgetRow,
                gridPositionColumn = a2,
                uiTreatmentType = ITEM_GROUP,
            }
        )
    end

    local adTrackingDataByItemId = a1.adTrackingDataByItemId
    local content = if not widgetInfo then nil else widgetInfo.content
    local v13 = {content, u10, itemsPerRow}
    local v14 = React.useMemo(
        function() -- Line: 295; upvalues: Cryo (upval), content (val), u10 (val), itemsPerRow (val)
            return Cryo.List.getRange(
                content or {},
                1,
                u10 * itemsPerRow
            )
        end,
        v13
    )
    local v15 = useOnCatalogSortImpressionsDetectedCallback({
        widgetInfo = widgetInfo,
        widgetAnalyticsInfo = a1.widgetAnalyticsInfo,
        widgetRow = a1.widgetRow,
        itemsPerRow = itemsPerRow,
        uiTreatmentType = ITEM_GROUP,
    })

    return {
        headerText = widgetTitle,
        headerDescription = widgetDescription,
        informationPopoverText = informationPopoverText,
        onInformationIconActivated = v12,
        seeAllCallback = if not FFlagAXSduiSeeAllClickLogging then a1.onSeeAll else v6,
        seeAllRef = if not FFlagAXSduiSeeAllClickLogging then nil else v5,
        itemsPerRow = itemsPerRow,
        itemGap = Medium,
        gridItems = v14,
        renderTile = function(a1_2, a2)
            -- Line: 265
            -- upvalues: buildPerTileAnalyticsInfo (val), React (upval), WidgetTileWithImpressionsTagging (val)
            -- upvalues: u100 (val), widgetInfo (val), WidgetConstants (upval)
            -- upvalues: FFlagAXWidgetTileRemoveUnusedProps (upval), u63 (val), a1 (val), itemsPerRow (val), u182 (val)
            -- upvalues: u34 (val), FFlagAXSduiSponsoredItemClickTracking (upval), adTrackingDataByItemId (val)
            -- types: a2: number
            local v1 = buildPerTileAnalyticsInfo(a1_2, a2)
            local createElement = React.createElement
            local v2 = {size = UDim2.new(0, u100, 0, 0)}
            v2.cardStyle = if not widgetInfo then
                nil
            else
                if not widgetInfo.template then nil else widgetInfo.template.cardStyle
            local type = a1_2.type or WidgetConstants.ContentType.Asset
            v2.contentType = type
            v2.tileContentType = if not FFlagAXWidgetTileRemoveUnusedProps then
                widgetInfo and widgetInfo.type
            else
                nil
            v2.contentId = a1_2.id or ""
            v2.index = a2
            v2.refCache = u63
            v2.resultsListRef = a1.gridRef
            v2.itemDetailsPeekViewRefs = a1.itemDetailsPeekViewRefs
            v2.itemsPerRow = itemsPerRow
            v2.analyticsItemCountPerPage = itemsPerRow
            v2.isCreatorNameVisible = u182.isCreatorNameVisible
            v2.isTitleVisible = u182.isTitleVisible
            v2.isPriceVisible = u182.isPriceVisible
            v2.impressionsTag = u34
            v2.widgetAnalyticsInfo = v1
            v2.onThumbnailLoaded = a1.onThumbnailLoaded
            v2.adTrackingData = if not FFlagAXSduiSponsoredItemClickTracking then
                nil
            else
                if not adTrackingDataByItemId then
                    nil
                else
                    if not a1_2.id then nil else adTrackingDataByItemId[a1_2.id]

            return createElement(WidgetTileWithImpressionsTagging, v2)
        end,
        containerRef = v3,
        impressionsKey = u34,
        widgetRow = a1.widgetRow,
        onItemsUpdatedSignal = v4,
        onImpressionsDetected = v15,
        filterImpressionFunc = if not FFlagAXDeferLookImpressionsForHydration then v9 else v10,
        horizontalMargin = a1.horizontalMargin,
        widgetId = id,
    }
end