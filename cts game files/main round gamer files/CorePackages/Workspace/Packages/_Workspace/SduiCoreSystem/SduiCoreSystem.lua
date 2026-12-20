-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem
-- Decompile time: 22.06 ms

local SduiActionType = require(script.SduiActionType)
local SduiImpressionEventType = require(script.SduiImpressionEventType)
local SduiBuilderTypes = require(script.SduiBuilderTypes)
local SduiComponentType = require(script.SduiComponentType)
local SduiConfigTypes = require(script.SduiConfigTypes)
local SduiContentTypes = require(script.SduiContentTypes)

require(script.SduiDataStoreTypes)
require(script.SduiFocusNavigationTypes)
require(script.ClientBinding.SduiPoolStoreTypes)

local PropResultCategory = require(script.ClientBinding.PropResultCategory)
local SduiErrors = require(script.SduiErrors)
local getSduiClientPageScope = require(script.ClientBinding.getSduiClientPageScope)

return {
    ["jest.config"] = script["jest.config"],
    executeAction = require(script.executeAction),
    createSduiErrorLogger = require(script.createSduiErrorLogger),
    addSduiErrorContextFields = require(script.addSduiErrorContextFields),
    findAnalyticsField = require(script.findAnalyticsField),
    findAnalyticsFieldInAncestors = require(script.findAnalyticsFieldInAncestors),
    getActionTelemetryFieldValue = require(script.getActionTelemetryFieldValue),
    getSduiComponentWrapper = require(script.getSduiComponentWrapper),
    cloneWithLocalProps = require(script.cloneWithLocalProps),
    reportUnifiedLoggingAction = require(script.Analytics.reportUnifiedLoggingAction),
    reportUnifiedLoggingImpressions = require(script.Analytics.reportUnifiedLoggingImpressions),
    parseProps = require(script.parseProps),
    SduiActionParams = require(script.SduiActionParams),
    SduiActionType = SduiActionType,
    SduiImpressionEventType = SduiImpressionEventType,
    SduiBuilder = require(script.SduiBuilder),
    SduiBuilderTypes = SduiBuilderTypes,
    SduiCollectionAnalyticsBuilder = require(script.Analytics.SduiCollectionAnalyticsBuilder),
    SduiComponent = require(script.SduiComponent),
    SduiComponentType = SduiComponentType,
    SduiConfigTypes = SduiConfigTypes,
    SduiContentTypes = SduiContentTypes,
    SduiErrors = SduiErrors,
    SduiInstrumentation = require(script.SduiInstrumentation),
    SduiLogger = require(script.SduiLogger),
    SduiMockUtils = require(script.ClientBinding.SduiMockUtils),
    SduiParseHelpers = require(script.SduiParseHelpers),
    SduiPoolStore = require(script.ClientBinding.SduiPoolStore),
    SduiParsers = require(script.SduiParsers),
    SduiResponsiveHelpers = require(script.SduiResponsiveHelpers),
    SduiTemplateRegistry = require(script.SduiTemplateRegistry),
    SduiUsageRecorder = require(script.Analytics.SduiUsageRecorder),
    recordTemplateUsage = require(script.Analytics.recordTemplateUsage),
    recordV1ComponentUsage = require(script.Analytics.recordV1ComponentUsage),
    recordV1RegisteredTemplates = require(script.Analytics.recordV1RegisteredTemplates),
    useCurrentSignalState = require(script.useCurrentSignalState),
    useUidRefString = require(script.useUidRefString),
    validateInterface = require(script.validateInterface),
    validateSduiComponentConfig = require(script.validateSduiComponentConfig),
    getSduiClientBindingBuilder = function() -- Line: 113
        return require(script.ClientBinding.SduiClientBindingBuilder)
    end,
    getSduiDataBinder = function() -- Line: 116
        return require(script.ClientBinding.SduiDataBinder)
    end,
    getProtoVariableMapper = function() -- Line: 119
        return require(script.ClientBinding.ProtoVariableMapper)
    end,
    getDefaultHydrationIdPaths = function() -- Line: 122
        return require(script.ClientBinding.defaultHydrationIdPaths)
    end,
    createBuilderConfig = function(a1) -- Line: 125
        return require(script.ClientBinding.createBuilderConfig)(a1)
    end,
    getSduiActionHandlerRegistry = function() -- Line: 129
        return require(script.getSduiActionHandlerRegistry)()
    end,
    getSduiImpressionHandlerRegistry = function() -- Line: 132
        return require(script.getSduiImpressionHandlerRegistry)()
    end,
    getSduiTelemetryHandlerNameRegistry = function() -- Line: 135
        return require(script.getSduiTelemetryHandlerNameRegistry)()
    end,
    getSduiServiceDependenciesStore = function() -- Line: 138
        return require(script.ClientBinding.getSduiServiceDependenciesStore)()
    end,
    getOneByTwoTileFlowIdsFromPools = function(a1) -- Line: 141
        return require(script.ClientBinding.PropBuilder.SduiPoolEntryHelpers).getOneByTwoTileFlowIdsFromPools(a1)
    end,
    getSduiTokensStore = function() -- Line: 146
        return require(script.ClientBinding.getSduiTokensStore)()
    end,
    getSduiPolicyStore = function() -- Line: 149
        return require(script.ClientBinding.getSduiPolicyStore)()
    end,
    getSduiComponentRegistry = require(script.getSduiComponentRegistry),
    getComponentConfigProp = require(script.ClientBinding.getComponentConfigProp),
    PropResultCategory = PropResultCategory,
    getSduiClientPageScope = getSduiClientPageScope,
    usePageScopeRef = require(script.ClientBinding.usePageScopeRef),
    SduiCapabilities = require(script.ClientBinding.SduiCapabilities),
}