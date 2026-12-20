-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemCarouselSort.useCatalogItemCarouselSortViewModel
-- Decompile time: 12.27 ms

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

require(script.Parent.CatalogItemCarouselSortView)

local u149 = game:DefineFastInt("AXCarouselLoadingBuffer", 1)
local u155 = game:DefineFastInt("AXCarouselPeakFraction", 33)
local u161 = game:DefineFastInt("AXCarouselItemsBasedOnFrameSize", 3)
local u162 = {leftPosition = 28, rightPosition = 15}

local function computeItemWidth(a1, a2, a3) -- Line: 119; types: a1: number, a2: number, a3: number
    local v1
    return (math.floor((math.max(0, a1 - ((if not (a2 > 0) then 1 else a2) - 1) * a3)) / v1))
end

return function(a1, a2)
    -- Line: 126
    -- upvalues: useCatalogPageMonolithDependencies (val), useTokens (val), React (val)
    -- upvalues: useOnRequestImpressionsSignal (val), FFlagAXSduiSeeAllClickLogging (val)
    -- upvalues: useCatalogSortSeeAllLogging (val), useFirstSeenImpressionFilter (val)
    -- upvalues: FFlagAXSduiSortSessionImpressionDedup (val), useSessionSeenImpressionFilter (val)
    -- upvalues: useDeferLooksWithoutHydrationFilter (val), useComposedImpressionFilter (val)
    -- upvalues: FFlagAXDeferLookImpressionsForHydration (val), useStore (val), u161 (val), u155 (val)
    -- upvalues: useHydrateCatalogSortOnDemandEffect (val), useLocalization (val)
    -- upvalues: FFlagAXCatalogItemInformationPopover (val), useOpenInformationPopover (val)
    -- upvalues: getFooterVisibilityFromItemFooters (val), UnifiedEventLogEnums (val)
    -- upvalues: useAddUnifiedLoggingToCatalogSortEffect (val), ItemTypeEnum (val), selectHydratedLookType (val)
    -- upvalues: Cryo (val), WidgetConstants (val), FFlagAXWidgetTileRemoveUnusedProps (val), u149 (val)
    -- upvalues: useOnCatalogSortImpressionsDetectedCallback (val), u162 (val)
    -- types: a1: table
    local v1
    local WidgetTileWithImpressionsTagging = useCatalogPageMonolithDependencies().WidgetTileWithImpressionsTagging
    local v2 = useTokens()
    local widgetInfo = a1.widgetInfo
    local widgetConfiguration = a1.widgetConfiguration
    local itemsPerRow = a1.itemsPerRow
    local v3 = React.useRef(nil)
    local u15 = useOnRequestImpressionsSignal()
    local v4 = nil
    local v5 = nil

    if FFlagAXSduiSeeAllClickLogging then
        local v6, v7 = useCatalogSortSeeAllLogging(a1.onSeeAll, a1.widgetAnalyticsInfo)
        v4 = v6
        v5 = v7
    end

    local id = widgetInfo and widgetInfo.id or ""
    local u33 = "WIDGET_CAROUSEL" .. "_" .. id
    local v8 = useFirstSeenImpressionFilter(id)

    if FFlagAXSduiSortSessionImpressionDedup then
        v8 = useSessionSeenImpressionFilter(id)
    end

    local v9 = useComposedImpressionFilter({useDeferLooksWithoutHydrationFilter(widgetInfo), v8})
    local u62 = React.useMemo(
        function() -- Line: 183; upvalues: React (upval)
            return (setmetatable(
                {},
                {
                    __index = function(a1, a2) -- Line: 185; upvalues: React (upval)
                        local v1 = React.createRef()
                        rawset(a1, a2, v1)

                        return v1
                    end,
                }
            ))
        end,
        {}
    )
    local u64 = useStore()
    local v10 = math.min(if not widgetInfo then 0 else if not widgetInfo.content then 0 else #widgetInfo.content, itemsPerRow * u161 - u161 + 1)
    local Medium = v2.Gap.Medium
    local v11 = a1.rowWidth or 0
    local v12 = itemsPerRow + u155 / 100
    local u123 = math.floor((math.max(0, v11 - ((if not (v12 > 0) then 1 else v12) - 1) * Medium)) / v1)
    v12 = v10 * u123 + math.max(0, v10 - 1) * Medium
    local u135, u136 = React.useState({cardWindowStart = 1, cardWindowIndex = 1})

    useHydrateCatalogSortOnDemandEffect(widgetInfo, widgetConfiguration, itemsPerRow)

    local v13 = {u135, u123, Medium, u15}
    local v14 = React.useCallback(
        function(a1)
            -- Line: 223
            -- upvalues: u123 (val), Medium (val), u135 (val), u136 (val), u15 (val)
            -- types: a1: userdata
            if not a1 then
                return
            end

            local X = a1.CanvasPosition.X
            local v1 = math.max(1, u123 + Medium)
            local v2 = math.max(1, (math.floor(X / v1)))
            local v3 = math.max(0, (math.floor(X / v1))) + 1

            if v2 ~= u135.cardWindowStart or v3 ~= u135.cardWindowIndex then
                u136({cardWindowStart = v2, cardWindowIndex = v3})
                u15:fire()
            end
        end,
        v13
    )
    v13 = {
        widgetTitle = if not widgetInfo then
            nil
        else
            if not widgetInfo.template then nil else widgetInfo.template.title,
    }
    v13.widgetDescription = if not widgetInfo then
        nil
    else
        if not widgetInfo.template then nil else widgetInfo.template.description
    local v15 = useLocalization(v13)
    local widgetTitle = nil
    local widgetDescription = nil
    local informationPopoverText = nil

    if widgetInfo and widgetInfo.template then
        widgetTitle = if not widgetInfo.template.title then
            widgetInfo.template.localizedTitle
        else
            v15.widgetTitle
        widgetDescription = if not widgetInfo.template.description then
            widgetInfo.template.localizedDescription
        else
            v15.widgetDescription

        if FFlagAXCatalogItemInformationPopover then
            informationPopoverText = widgetInfo.template.informationPopoverText
        end
    end

    local v16 = nil

    if FFlagAXCatalogItemInformationPopover then
        v16 = useOpenInformationPopover(widgetTitle, informationPopoverText)
    end

    local u238 = getFooterVisibilityFromItemFooters(if not widgetInfo then nil else if not widgetInfo.template then nil else widgetInfo.template.itemFooters)
    local CAROUSEL = UnifiedEventLogEnums.WidgetUiTreatment.CAROUSEL

    useAddUnifiedLoggingToCatalogSortEffect({
        containerRef = v3,
        widgetInfo = widgetInfo,
        widgetAnalyticsInfo = a1.widgetAnalyticsInfo,
        widgetRow = a1.widgetRow,
        uiTreatmentType = CAROUSEL,
        seeAllRef = if not FFlagAXSduiSeeAllClickLogging then nil else v4,
        seeAllCallback = if not FFlagAXSduiSeeAllClickLogging then nil else a1.onSeeAll,
    })

    local function buildPerTileAnalyticsInfo(a1_2, a2)
        -- Line: 277
        -- upvalues: FFlagAXDeferLookImpressionsForHydration (upval), ItemTypeEnum (upval)
        -- upvalues: selectHydratedLookType (upval), u64 (val), Cryo (upval), a1 (val), widgetInfo (val), CAROUSEL (val)
        -- types: a2: number
        local v1 = nil

        if not FFlagAXDeferLookImpressionsForHydration and a1_2.type == ItemTypeEnum.Look then
            v1 = selectHydratedLookType(u64:getState(), a1_2.id)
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
                uiTreatmentType = CAROUSEL,
            }
        )
    end

    local u439 = math.min(v10, u135.cardWindowStart + itemsPerRow + u149)
    local content = if not widgetInfo then nil else widgetInfo.content
    local v17 = {content, u439}
    local v18 = React.useMemo(
        function() -- Line: 342; upvalues: content (val), u439 (val)
            local v1
            local v2 = content or {}
            local v3 = {}

            for i = 1, u439 do
                v1 = v2[i]
                table.insert(
                    v3,
                    {
                        id = if not v1 then nil else v1.id,
                        type = if not v1 then nil else v1.type,
                        absoluteIndex = i,
                        gridInformation = {row = 1, column = i},
                    }
                )
            end

            return v3
        end,
        v17
    )
    local v19 = useOnCatalogSortImpressionsDetectedCallback({
        widgetInfo = widgetInfo,
        widgetAnalyticsInfo = a1.widgetAnalyticsInfo,
        widgetRow = a1.widgetRow,
        itemsPerRow = itemsPerRow,
        uiTreatmentType = CAROUSEL,
    })

    return {
        headerText = widgetTitle,
        headerDescription = widgetDescription,
        informationPopoverText = informationPopoverText,
        onInformationIconActivated = v16,
        seeAllCallback = if not FFlagAXSduiSeeAllClickLogging then a1.onSeeAll else v5,
        seeAllRef = if not FFlagAXSduiSeeAllClickLogging then nil else v4,
        itemsPerRow = itemsPerRow,
        itemGap = Medium,
        itemWidth = u123,
        canvasWidth = v12,
        carouselItemCount = math.max(1, v10),
        carouselIndex = u135.cardWindowIndex,
        visibleItems = v18,
        renderTile = function(a1_2, a2)
            -- Line: 308
            -- upvalues: buildPerTileAnalyticsInfo (val), React (upval), WidgetTileWithImpressionsTagging (val)
            -- upvalues: u123 (val), widgetInfo (val), WidgetConstants (upval)
            -- upvalues: FFlagAXWidgetTileRemoveUnusedProps (upval), u62 (val), a1 (val), itemsPerRow (val), u238 (val)
            -- upvalues: u33 (val)
            -- types: a2: number
            local v1 = buildPerTileAnalyticsInfo(a1_2, a2)
            local createElement = React.createElement
            local v2 = {size = UDim2.new(0, u123, 0, 0)}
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
            v2.refCache = u62
            v2.resultsListRef = a1.gridRef
            v2.itemDetailsPeekViewRefs = a1.itemDetailsPeekViewRefs
            v2.itemsPerRow = itemsPerRow
            v2.analyticsItemCountPerPage = itemsPerRow
            v2.isCreatorNameVisible = u238.isCreatorNameVisible
            v2.isTitleVisible = u238.isTitleVisible
            v2.isPriceVisible = u238.isPriceVisible
            v2.impressionsTag = u33
            v2.widgetAnalyticsInfo = v1
            v2.onThumbnailLoaded = a1.onThumbnailLoaded

            return createElement(WidgetTileWithImpressionsTagging, v2)
        end,
        onScrollChanged = v14,
        containerRef = v3,
        impressionsKey = u33,
        widgetRow = a1.widgetRow,
        onItemsUpdatedSignal = u15,
        onImpressionsDetected = v19,
        filterImpressionFunc = if not FFlagAXDeferLookImpressionsForHydration then v8 else v9,
        carouselMargin = v2.Margin.Large,
        carouselArrowStyleProps = u162,
        horizontalMargin = a1.horizontalMargin,
        widgetId = id,
        ref = a2,
    }
end