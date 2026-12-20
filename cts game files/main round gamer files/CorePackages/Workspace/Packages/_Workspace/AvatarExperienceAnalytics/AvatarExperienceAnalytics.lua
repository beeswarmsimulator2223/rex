-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics
-- Decompile time: 19.44 ms

local Parent = script.Parent
local AnalyticsService = require(script.AnalyticsService)
local AvatarExperienceAnalyticsService = require(script.AvatarExperienceAnalyticsService)
local AXUnifiedEventFilter = require(script.AXUnifiedEventFilter)
local addUnifiedEventLogging = require(script.addUnifiedEventLogging)
local useUnifiedEventListener = require(script.useUnifiedEventListener)
local sendUnifiedEventLog = require(script.sendUnifiedEventLog)
local sendUnifiedEventLogForInstance = require(script.sendUnifiedEventLogForInstance)
local sendPassthroughUnifiedEventLog = require(script.sendPassthroughUnifiedEventLog)
local logWidgetLoaded = require(script.logWidgetLoaded)
local flushDeferredWidgetLoaded = require(script.flushDeferredWidgetLoaded)
local sendUnifiedEventForDeferredAction = require(script.sendUnifiedEventForDeferredAction)
local normalizeDiscoveryPurchaseEntity = require(script.normalizeDiscoveryPurchaseEntity)
local buildDiscoveryPurchaseAttempt = require(script.buildDiscoveryPurchaseAttempt)
local sendUnifiedClickItemDetailsEvent = require(script.sendUnifiedClickItemDetailsEvent)
local sendUnifiedEventsForMultiItemShopping = require(script.sendUnifiedEventsForMultiItemShopping)
local UnifiedEventLogConstants = require(script.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(script.UnifiedEventLogEnums)

require(script.Generated.UnifiedEventTypes)

local UnifiedEventEnums = require(Parent.UnifiedEventEnums)
local TagBasedImpressionsDetector = require(script.TagBasedImpressionsDetector)

return {
    AnalyticsService = AnalyticsService,
    AvatarExperienceAnalyticsService = AvatarExperienceAnalyticsService,
    AXUnifiedEventFilter = AXUnifiedEventFilter,
    addUnifiedEventLogging = addUnifiedEventLogging,
    useUnifiedEventListener = useUnifiedEventListener,
    sendUnifiedEventLog = sendUnifiedEventLog,
    sendUnifiedEventLogForInstance = sendUnifiedEventLogForInstance,
    sendPassthroughUnifiedEventLog = sendPassthroughUnifiedEventLog.send,
    sendPassthroughUnifiedEventLogForInstance = sendPassthroughUnifiedEventLog.sendForInstance,
    logWidgetLoaded = logWidgetLoaded,
    flushDeferredWidgetLoaded = flushDeferredWidgetLoaded,
    sendUnifiedEventForDeferredAction = sendUnifiedEventForDeferredAction,
    sendPartialUnifiedEventForDeferredAction = sendUnifiedEventForDeferredAction,
    normalizeDiscoveryPurchaseEntity = normalizeDiscoveryPurchaseEntity,
    buildDiscoveryPurchaseAttempt = buildDiscoveryPurchaseAttempt,
    sendUnifiedClickItemDetailsEvent = sendUnifiedClickItemDetailsEvent,
    sendUnifiedEventsForMultiItemShopping = sendUnifiedEventsForMultiItemShopping,
    getSduiMarketplaceItemImpressionsHandler = function() -- Line: 74
        return require(script.Sdui.SduiMarketplaceItemImpressionsHandler)
    end,
    getSduiOpenMarketplaceTryOnAction = function() -- Line: 81
        return require(script.Sdui.SduiOpenMarketplaceTryOnAction)
    end,
    UnifiedEventLogConstants = UnifiedEventLogConstants,
    UnifiedEventLogEnums = UnifiedEventLogEnums,
    UnifiedEventEnums = UnifiedEventEnums,
    useUnifiedEventImpressionsReporter = require(script.useUnifiedEventImpressionsReporter),
    useRequestImpressionsOnTagAdded = require(script.useRequestImpressionsOnTagAdded),
    useUnifiedEventTagging = require(script.useUnifiedEventTagging),
    TagBasedImpressionsDetector = TagBasedImpressionsDetector,
    AvatarExperienceImpressionsDetector = require(script.AvatarExperienceImpressionsDetector),
    AvatarExperienceScreenSizeImpressionsDetector = require(script.AvatarExperienceScreenSizeImpressionsDetector),
    sendAXStat = require(script.sendAXStat),
    sendAXCounterV2 = require(script.sendAXCounterV2),
    UnifiedEventCounterAggregator = require(script.Lib.UnifiedEventCounterAggregator),
    getAvatarEventCounterNameWithPlatform = require(script.getAvatarEventCounterNameWithPlatform),
    reportAvatarEventCounterNoAnalyticsArgument = require(script.reportAvatarEventCounterNoAnalyticsArgument),
    reportAvatarEventCounterV1 = require(script.reportAvatarEventCounterV1),
    reportAvatarEditorServiceCounter = require(script.reportAvatarEditorServiceCounter),
    Flags = {
        FFlagAllowCustomUnifiedEventFilter = require(script.FFlagAllowCustomUnifiedEventFilter),
        FFlagAXAvatarEditorServiceTelemetryV2 = require(Parent.AvatarExperienceFlags).FFlagAXAvatarEditorServiceTelemetryV2,
        FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = require(Parent.AvatarExperienceFlags).FFlagAXDeprecateAvatarEditorServiceTelemetryV1,
        FFlagAXUnifiedEventCounters = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventCounters,
        FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads,
    },
    reportBackgroundUserActionCounter = require(script.reportBackgroundUserActionCounter),
    Enums = {
        ImpressionEnums = require(script.Enums.ImpressionEnums),
        UnifiedLoggingElementNameEnums = require(script.Enums.UnifiedLoggingElementNameEnums),
        UnifiedLoggingSectionEnums = require(script.Enums.UnifiedLoggingSectionEnums),
    },
    Lib = {
        CartIdService = require(script.Lib.CartIdService),
        JourneySession = require(script.Lib.JourneySession),
    },
    Store = {
        SeenImpressionsStore = require(script.Store.SeenImpressionsStore),
        UnifiedEventPageStore = require(script.Store.UnifiedEventPageStore),
        UnifiedSelectionListStore = require(script.Store.UnifiedSelectionListStore),
    },
    Surfaces = {
        SlotBasedEditorAnalytics = require(script.Surfaces.SlotBasedEditorAnalytics),
        SupportRegionAvatarOverlayAnalytics = require(script.Surfaces.SupportRegionAvatarOverlayAnalytics),
    },
    Utils = {
        UnifiedEventLoggingUtils = require(script.Utils.UnifiedEventLoggingUtils),
        aliasSortAndFiltersToLegacyKeys = require(script.Utils.aliasSortAndFiltersToLegacyKeys),
        getMarketplaceUnifiedItemType = require(script.Utils.getMarketplaceUnifiedItemType),
        getMarketplaceUnifiedAssetType = require(script.Utils.getMarketplaceUnifiedAssetType),
        getMarketplaceUnifiedBundleType = require(script.Utils.getMarketplaceUnifiedBundleType),
        getMarketplaceUnifiedLookType = require(script.Utils.getMarketplaceUnifiedLookType),
        getWidgetAttributionFields = require(script.Utils.getWidgetAttributionFields),
        getTimedOptionForItemData = require(script.Utils.getTimedOptionForItemData),
        getUnifiedEventsForMIS = require(script.Utils.getUnifiedEventsForMIS),
        getUnifiedLoggingSurface = require(script.Utils.getUnifiedLoggingSurface),
        getUnifiedLoggingSurfaceForAppPage = require(script.Utils.getUnifiedLoggingSurfaceForAppPage),
        getUnifiedLoggingSurfaceForRoute = require(script.Utils.getUnifiedLoggingSurfaceForRoute),
        mapAnalyticsMetadataFields = require(script.Utils.mapAnalyticsMetadataFields),
        mapMarketplaceSurfaceToUnifiedLoggingSurface = require(script.Utils.mapMarketplaceSurfaceToUnifiedLoggingSurface),
        getItemSelectionAction = require(script.Utils.getItemSelectionAction),
        getCatalogItemUnifiedLoggingFields = require(script.Utils.getCatalogItemUnifiedLoggingFields),
        ViewRecyclerImpressionsUtils = require(script.Utils.ViewRecyclerImpressionsUtils),
    },
    Constants = require(script.Constants),
    ImpressionsReporter = {
        ImpressionsUtil = require(script.ImpressionsReporter.ImpressionsUtil),
        OrganicEventImpressionsSchema = require(script.ImpressionsReporter.OrganicEventImpressionsSchema),
    },
    Events = {
        BulkPurchaseMissingPurchaseOptionsCounter = require(script.Events.BulkPurchaseMissingPurchaseOptionsCounter),
    },
    ["jest.config"] = script["jest.config"],
}