-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiComponent
-- Decompile time: 28.76 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SduiBuilder = require(SduiCoreSystem.SduiBuilder)
local SduiBuilderTypes = require(SduiCoreSystem.SduiBuilderTypes)

require(SduiCoreSystem.SduiComponentType)

local SduiConditionalPropWrapper = require(SduiCoreSystem.ConditionalProps.SduiConditionalPropWrapper)
local SduiConfigTypes = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiErrorType = SduiErrors.SduiErrorType
local SduiBuilderProcessingPhase = SduiBuilderTypes.SduiBuilderProcessingPhase
local compareSduiProps = require(SduiCoreSystem.compareSduiProps)
local compareSduiAnalyticsContext = require(SduiCoreSystem.compareSduiAnalyticsContext)
local SduiCompat = require(Parent.SduiCompat)
local mapServerBindingProps = SduiCompat.mapServerBindingProps
local ServerBindingPropMap = SduiCompat.ServerBindingPropMap
local parseProps = require(SduiCoreSystem.parseProps)
local validateInterface = require(SduiCoreSystem.validateInterface)
local UiComponentInterface = SduiConfigTypes.UiComponentInterface
local SduiUsageRecorder = require(SduiCoreSystem.Analytics.SduiUsageRecorder)
local recordV1ComponentUsage = require(SduiCoreSystem.Analytics.recordV1ComponentUsage)
local u59 = {}
local u60 = nil

local function SduiErrorComponent(a1) -- Line: 43; upvalues: React (val)
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(0, 100, 0, 100)}
    )
end

local u65 = React.memo(
    function(a1)
        -- Line: 51
        -- upvalues: SduiBuilderProcessingPhase (val), React (val), SduiBuilder (val), compareSduiAnalyticsContext (val)
        -- upvalues: SduiErrorType (val), SduiErrorComponent (val), Cryo (val), u59 (val), mapServerBindingProps (val)
        -- upvalues: ServerBindingPropMap (val), parseProps (val), validateInterface (val), u60 (ref)
        local v1, v2
        local __processed = a1.componentConfig.__processed
        local Render = if not __processed then
            SduiBuilderProcessingPhase.Lazy
        else
            SduiBuilderProcessingPhase.Render
        local componentConfig = a1.componentConfig
        local sduiContext = a1.sduiContext
        local debugName = a1.debugName
        local parentAnalyticsContext = a1.parentAnalyticsContext
        local localAnalyticsData = a1.localAnalyticsData
        local extraLocalProps = a1.extraLocalProps
        local conditionalProps = a1.conditionalProps
        local instrumentation = sduiContext.dependencies.instrumentation

        instrumentation:startTimerFlow("BuildPropsAndChildren")

        local v3 = React.useRef(nil)

        if v3.current ~= nil then
            local v4 = SduiBuilder.buildAnalyticsContext(componentConfig, parentAnalyticsContext, localAnalyticsData)

            if not compareSduiAnalyticsContext(v3.current, v4) then
                v3.current = v4
            end
        else
            v3.current = SduiBuilder.buildAnalyticsContext(componentConfig, parentAnalyticsContext, localAnalyticsData)
        end

        local current = v3.current
        local v5 = SduiBuilder.getComponentType(componentConfig, sduiContext)

        if v5 == nil then
            sduiContext.dependencies.logger.reportError(
                SduiErrorType.NilComponentType,
                {
                    message = ("Unable to resolve componentType for component with template %*"):format(componentConfig and componentConfig.templateKey or nil),
                    name = debugName,
                },
                sduiContext.appPage
            )

            instrumentation:stopTimerFlow("BuildPropsAndChildren", sduiContext, true)

            return React.createElement(SduiErrorComponent)
        end

        local v6 = sduiContext.componentDefinitions:getComponent(v5)

        if v6 == nil then
            sduiContext.dependencies.logger.reportError(
                SduiErrorType.NoComponentRegistered,
                {componentType = v5, name = debugName},
                sduiContext.appPage
            )

            instrumentation:stopTimerFlow("BuildPropsAndChildren", sduiContext, true)

            return React.createElement(SduiErrorComponent)
        end

        instrumentation:startTimerFlow("ParseProps")

        local v7 = conditionalProps or u59
        local v8 = Cryo.Dictionary.join(componentConfig.props or u59, v7)

        if not __processed then
            v1, v2 = mapServerBindingProps(v8, ServerBindingPropMap)

            if v1 then
                for i, j in v1 do
                    v8[i] = j
                end
            end

            if v2 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrorType.UnmappedServerBindingProp,
                    {
                        componentType = v5,
                        name = debugName,
                        message = ("Unmapped PascalCase props detected: %*. These props will not reach the camelCase component."):format((table.concat(v2, ", "))),
                    },
                    sduiContext.appPage
                )
            end
        end

        parseProps(v5, v8, debugName, sduiContext, current, nil, Render)

        if extraLocalProps then
            v8 = Cryo.Dictionary.join(v8, extraLocalProps)
        end

        v8.componentConfig = componentConfig
        v8.sduiContext = sduiContext
        v8.debugName = debugName
        v8.analyticsContext = current

        if not __processed then
            v1 = sduiContext.componentDefinitions:getPropInterface(v5)

            if v1 then
                v2, v7 = validateInterface(v8, v1)

                if not v2 then
                    instrumentation:stopTimerFlow("ParseProps", sduiContext, true)

                    sduiContext.dependencies.logger.reportError(
                        SduiErrorType.InvalidProps,
                        {componentType = v5, name = debugName, message = v7},
                        sduiContext.appPage
                    )

                    return React.createElement(SduiErrorComponent)
                end
            end
        end

        instrumentation:stopTimerFlow("ParseProps", sduiContext)

        v1 = if not componentConfig.children then nil else {}

        if componentConfig.children then
            local v9
            assert(v1, "reactChildren must exist")

            for k, n in componentConfig.children do
                v9 = ("%*_%*"):format(n.componentType, k)
                v1[v9] = (React.createElement(
                    u60,
                    {
                        componentConfig = n,
                        sduiContext = sduiContext,
                        parentAnalyticsContext = current,
                        extraLocalProps = {index = k, layoutOrder = k},
                        debugName = v9,
                    }
                ))
            end
        end

        instrumentation:stopTimerFlow("BuildPropsAndChildren", sduiContext)

        return React.createElement(v6, v8, v1)
    end,
    compareSduiProps
)

function u60(a1)
    -- Line: 172
    -- upvalues: SduiErrorType (val), React (val), SduiErrorComponent (val), validateInterface (val)
    -- upvalues: UiComponentInterface (val), SduiErrors (val), recordV1ComponentUsage (val), SduiUsageRecorder (val)
    -- upvalues: SduiConditionalPropWrapper (val), u65 (val)
    if not a1.componentConfig then
        a1.sduiContext.dependencies.logger.reportError(
            SduiErrorType.NilComponentConfig,
            {name = a1.debugName},
            a1.sduiContext.appPage
        )
        return React.createElement(SduiErrorComponent)
    end

    if not a1.componentConfig.__processed then
        if a1.sduiContext.templateRegistry:shouldResolveTemplate(a1.componentConfig) then
            a1.sduiContext.templateRegistry:resolveTemplateForConfig(a1.componentConfig, a1.sduiContext)
        end

        local v1, v2 = validateInterface(a1.componentConfig, UiComponentInterface, false)

        if not v1 then
            a1.sduiContext.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.InvalidComponentConfig,
                {
                    message = ("Invalid config for component. err: %*"):format(v2),
                    componentType = a1.componentConfig.componentType,
                    name = a1.debugName,
                },
                a1.sduiContext.appPage
            )
        end
    end

    if not a1.componentConfig.__usageRecorded then
        recordV1ComponentUsage(a1.sduiContext.appPage, a1.componentConfig)

        a1.componentConfig.__usageRecorded = true
        SduiUsageRecorder.scheduleFlush()
    end

    if a1.componentConfig.conditionalProps then
        return React.createElement(
            SduiConditionalPropWrapper,
            {
                wrappedComponent = u65,
                sduiContext = a1.sduiContext,
                parentAnalyticsContext = a1.parentAnalyticsContext,
                extraLocalProps = a1.extraLocalProps,
                componentConfig = a1.componentConfig,
                debugName = a1.debugName,
                localAnalyticsData = a1.localAnalyticsData,
            }
        )
    end

    return React.createElement(u65, a1)
end

return (React.memo(u60, compareSduiProps))