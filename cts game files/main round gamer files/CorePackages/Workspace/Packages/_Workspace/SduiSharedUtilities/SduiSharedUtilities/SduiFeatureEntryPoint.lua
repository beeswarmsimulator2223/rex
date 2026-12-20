-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiFeatureEntryPoint
-- Decompile time: 7.14 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
require(SduiSharedUtilities.SduiLoadTimer)

local useCreateClientBindingSduiContext = require(SduiSharedUtilities.useCreateClientBindingSduiContext)
local useComponentConfig = require(SduiSharedUtilities.hooks.useComponentConfig)
local useComponentLifecycleTiming = require(SduiSharedUtilities.hooks.useComponentLifecycleTiming)
local useDataUpdatedTimestamp = require(SduiSharedUtilities.hooks.useDataUpdatedTimestamp)
local useLocalAnalyticsData = require(SduiSharedUtilities.hooks.useLocalAnalyticsData)
local useUiStatus = require(SduiSharedUtilities.hooks.useUiStatus)

require(SduiSharedUtilities.SduiIntegrationTypes)

local useStatefulRef = require(SduiSharedUtilities.hooks.useStatefulRef)
local SduiFeatureEntryPointUi = require(SduiSharedUtilities.ui.SduiFeatureEntryPointUi)
local FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler = (require(Parent.SharedFlags)).FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 64
        -- upvalues: useComponentConfig (val), useComponentLifecycleTiming (val), useDataUpdatedTimestamp (val)
        -- upvalues: useUiStatus (val), useStatefulRef (val), useCreateClientBindingSduiContext (val)
        -- upvalues: useLocalAnalyticsData (val), React (val), SduiFeatureEntryPointUi (val)
        -- upvalues: getSduiComponentWrapper (val), FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler (val)
        -- types: a1: table
        local configKey = a1.configKey
        local appPage = a1.appPage
        local shouldDisplayLoading = if a1.shouldDisplayLoading ~= nil then
            a1.shouldDisplayLoading
        else
            true
        local shouldDisplayError = if a1.shouldDisplayError ~= nil then
            a1.shouldDisplayError
        else
            true
        local v1 = useComponentConfig(configKey, a1.identifier)

        useComponentLifecycleTiming(a1.loadTimer, typeof(v1) == "table")

        local v2 = useDataUpdatedTimestamp(configKey, a1.identifier)
        local v3 = useUiStatus(configKey)
        local v4, v5 = useStatefulRef(a2)
        local v6 = useCreateClientBindingSduiContext(appPage, v4, nil, v2, configKey, a1.appCompositionEnabledOverride, a1.routeName)
        local v7 = useLocalAnalyticsData(configKey, appPage, a1.additionalAnalyticsData)
        local createElement = React.createElement
        local v8 = {
            onRetry = a1.onRetry,
            contentSlot = if not v1 then
                nil
            else
                React.createElement(
                    getSduiComponentWrapper(v1),
                    {
                        debugName = ("SduiFeatureEntryPoint-%*"):format(configKey),
                        componentConfig = v1,
                        sduiContext = v6,
                        localAnalyticsData = v7,
                        extraLocalProps = a1.extraLocalProps,
                    }
                ),
            uiStatus = v3,
            errorSlot = a1.errorSlot,
            loadingSlot = a1.loadingSlot,
            shouldDisplayLoading = shouldDisplayLoading,
            shouldDisplayError = shouldDisplayError,
            onAbsoluteSizeChange = if not FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler then nil else a1.onAbsoluteSizeChange,
        }
        local Size = if not a1.Size then UDim2.new(1, 0, 0, 0) else a1.Size
        v8.Size = Size
        v8.AutomaticSize = if not a1.AutomaticSize then
            Enum.AutomaticSize.Y
        else
            a1.AutomaticSize
        v8.Position = a1.Position
        v8.LayoutOrder = a1.LayoutOrder
        v8.ref = v5

        return createElement(SduiFeatureEntryPointUi, v8)
    end)
)