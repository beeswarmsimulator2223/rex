-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities
-- Decompile time: 7.75 ms

local SduiResponseType = require(script.SduiIntegrationTypes).SduiResponseType
local SduiRequestConcurrencyPolicy = require(script.SduiIntegrationTypes).SduiRequestConcurrencyPolicy
local SduiLoadTimer = require(script.SduiLoadTimer)
local SduiSurfaceLoadTimeTracker = require(script.SduiSurfaceLoadTimeTracker)

require(script.SduiIntegrationTypes)

local SduiPageAnalytics = require(script.SduiPageAnalytics)
local Parent = script.Parent

require(Parent.SduiCoreSystem)

local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagSduiApiStoreUpdateInputData = (require(Parent.SharedFlags)).FFlagSduiApiStoreUpdateInputData
local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint

return {
    ["jest.config"] = script["jest.config"],
    ["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
    SduiFocusTags = require(script.FocusNavigation.SduiFocusTags),
    OnNavigateBackWrapper = require(script.FocusNavigation.NavigateBackBindings).OnNavigateBackWrapper,
    useOnNavigateBack = function(a1, a2) -- Line: 53; types: a1: function
        return require(script.FocusNavigation.NavigateBackBindings).useOnNavigateBack(a1, a2)
    end,
    useInitialFocusOnTag = function(a1, a2) -- Line: 56; types: a1: string, a2: table
        require(script.FocusNavigation.useInitialFocusOnTag)(a1, a2)
    end,
    useSelectionOrderTracking = function(a1) -- Line: 59; types: a1: table
        require(script.FocusNavigation.useSelectionOrderTracking)(a1)
    end,
    usePageButtonBindings = function(a1, a2, a3) -- Line: 62; types: a1: table
        return require(script.FocusNavigation.usePageButtonBindings)(a1, a2, a3)
    end,
    useBackButtonBinding = function(a1) -- Line: 69; types: a1: function
        return require(script.FocusNavigation.useBackButtonBinding)(a1)
    end,
    createSduiFocusActivationStore = function() -- Line: 72
        return require(script.FocusNavigation.createSduiFocusActivationStore)()
    end,
    getSduiFocusActivationStore = function() -- Line: 75
        return require(script.FocusNavigation.getSduiFocusActivationStore)()
    end,
    useSduiFocusActivation = function(a1, a2) -- Line: 78; types: a1: string?, a2: function?
        require(script.FocusNavigation.useSduiFocusActivation)(a1, a2)
    end,
    createSduiApiStore = require(script.createSduiApiStore),
    getSduiApiStore = require(script.getSduiApiStore),
    SduiInputDataUpdates = if not FFlagSduiApiStoreUpdateInputData then nil else require(script.SduiInputDataUpdates),
    useDataHydrationAccountGeneration = if not FFlagHomePageRefetchOnDataHydrationAccountReset then
        nil
    else
        require(script.hooks.useDataHydrationAccountGeneration),
    fetchSduiTemplates = function(a1, a2) -- Line: 89; types: a1: table, a2: boolean?
        return require(script.fetchSduiTemplates)(a1, a2)
    end,
    createTemplateApiRequestConfig = function(a1) -- Line: 92; types: a1: table
        return require(script.createTemplateApiRequestConfig)(a1)
    end,
    handleSduiApiResponse = require(script.handleSduiApiResponse),
    prewarmAppTemplatesOnLaunch = function() -- Line: 96
        return require(script.prewarmAppTemplatesOnLaunch)()
    end,
    SduiLoadTimer = SduiLoadTimer,
    SduiSurfaceLoadTimeTracker = SduiSurfaceLoadTimeTracker,
    SduiPageEntryPoint = require(script.SduiPageEntryPoint),
    SduiPageWrapperEntryPoint = require(script.SduiPageWrapperEntryPoint),
    SduiFeedItem = require(script.SduiFeedItem),
    SduiFeedContext = require(script.SduiFeedContext),
    SduiFeedImpressionsDetector = require(script.SduiFeedImpressionsDetector),
    getSpacingAfterFeedItem = require(script.getSpacingAfterFeedItem),
    SduiVerticalFeedRules = require(script.SduiVerticalFeedRules),
    SduiPoolLayoutStoreWiring = require(script.SduiPoolLayoutStoreWiring),
    useFeedVideoScrollCallbacks = require(script.hooks.useFeedVideoScrollCallbacks),
    SduiPageNavigationHeader = require(script.SduiPageNavigationHeader),
    useScrollAwayHeaderPosition = require(script.useScrollAwayHeaderPosition),
    SduiFeatureEntryPoint = require(script.SduiFeatureEntryPoint),
    getSduiTemplateStore = require(script.getSduiTemplateStore),
    getSduiPageEntrySnackbarStore = require(script.getSduiPageEntrySnackbarStore),
    requestTemplateImage = require(script.ImageShare.imageShareHosts).requestTemplateImage,
    ImageShareError = require(script.ImageShare.ImageShareError),
    isImageShareInProgress = require(script.ImageShare.imageShareHosts).isImageShareInProgress,
    PageEntryImageShare = require(script.ImageShare.PageEntryImageShare),
    usePageEntrySnackbar = require(script.usePageEntrySnackbar),
    useComponentConfig = require(script.hooks.useComponentConfig),
    usePreferredTextSizeLineBudget = require(script.hooks.usePreferredTextSizeLineBudget),
    usePublishContainerWidth = require(script.hooks.usePublishContainerWidth),
    useEntrySurfacing = require(script.hooks.useEntrySurfacing),
    useInputData = require(script.hooks.useInputData),
    useSduiPageScopeField = require(script.hooks.useSduiPageScopeField),
    useUiStatus = require(script.hooks.useUiStatus),
    UiStatus = require(script.SduiIntegrationTypes).UiStatus,
    SduiProtobufResponseHelpers = require(script.SduiProtobufResponseHelpers),
    SduiPageAnalytics = SduiPageAnalytics,
    SduiRequestConcurrencyPolicy = SduiRequestConcurrencyPolicy,
    SduiRetryPolicy = require(script.SduiRetryPolicy),
    SduiResponseType = SduiResponseType,
    SduiApiStorePostConfigContentType = require(script.SduiApiStorePostConfig).SduiApiStorePostConfigContentType,
    SduiOverlayEntryPoint = require(script.SduiOverlayEntryPoint),
    getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope,
    usePageScopeRef = require(Parent.SduiCoreSystem).usePageScopeRef,
    SduiCapabilities = require(Parent.SduiCoreSystem).SduiCapabilities,
    getSduiDataBinder = require(Parent.SduiCoreSystem).getSduiDataBinder,
    streamingFeedMergeStrategy = require(script.streamingFeedMergeStrategy),
    buildSduiCollectionInfo = require(script.buildSduiCollectionInfo),
    getPreferredTextSizeLineBudget = require(script.getPreferredTextSizeLineBudget),
    isRobloxContentUrl = if not FFlagSduiPreloadImageClientHint then nil else require(script.isRobloxContentUrl),
}