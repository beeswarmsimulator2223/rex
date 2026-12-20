-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiBuilder
-- Decompile time: 12.43 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local tutils = require(Parent.tutils)
local SduiBuilderProcessingPhase = (require(SduiCoreSystem.SduiBuilderTypes)).SduiBuilderProcessingPhase

require(SduiCoreSystem.SduiComponentType)

local SduiConfigTypes = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorType = (require(SduiCoreSystem.SduiErrors)).SduiErrorType
local parseProps = require(SduiCoreSystem.parseProps)
local validateInterface = require(SduiCoreSystem.validateInterface)
local UiComponentInterface = SduiConfigTypes.UiComponentInterface
local SduiCompat = require(Parent.SduiCompat)
local mapServerBindingProps = SduiCompat.mapServerBindingProps
local ServerBindingPropMap = SduiCompat.ServerBindingPropMap
local SduiUsageRecorder = require(SduiCoreSystem.Analytics.SduiUsageRecorder)
local recordV1ComponentUsage = require(SduiCoreSystem.Analytics.recordV1ComponentUsage)
local u46 = {}

return {
    getComponentType = function(a1, a2) -- Line: 35
        if not a1.__isClientBinding and a2.templateRegistry:shouldResolveTemplate(a1) then
            a2.templateRegistry:resolveTemplateForConfig(a1, a2)
        end

        return a1.componentType
    end,
    buildAnalyticsContext = function(a1, a2, a3) -- Line: 45; upvalues: u46 (val), Cryo (val); types: a3: table?
        local v1 = a2 or u46
        local analyticsData = a1.analyticsData or u46
        local v2 = Cryo.Dictionary.join(v1.ancestorAnalyticsData or u46, v1.analyticsData or u46)
        local getCollectionData = v1.getCollectionData

        if a3 then
            analyticsData = Cryo.Dictionary.join(analyticsData, a3)
        end

        return {
            analyticsData = analyticsData,
            ancestorAnalyticsData = v2,
            getCollectionData = getCollectionData,
        }
    end,
    tryCreateEagerProcessedComponentConfig = function(a1, a2, a3, a4, a5)
        -- Line: 79
        -- upvalues: SduiErrorType (val), tutils (val), validateInterface (val), UiComponentInterface (val)
        -- upvalues: mapServerBindingProps (val), ServerBindingPropMap (val), recordV1ComponentUsage (val)
        -- upvalues: SduiUsageRecorder (val), parseProps (val), SduiBuilderProcessingPhase (val)
        -- types: a3: string, a5: boolean?
        local v1, v2, v3, v4, v5, v6
        local instrumentation = a2.dependencies.instrumentation

        instrumentation:startTimerFlow("EagerProcess")

        if not a1 then
            a2.dependencies.logger.reportError(
                SduiErrorType.NilComponentConfig,
                {name = a3},
                a2.appPage
            )

            instrumentation:stopTimerFlow("EagerProcess", a2, true)

            return false, a1
        end

        assert(a1, "componentConfig must exist")

        if a1.__processed then
            a2.dependencies.logger.reportError(
                SduiErrorType.EagerReprocessing,
                {
                    message = "Eagerly evaluating a component that has already been processed",
                    componentType = a1.componentType,
                    name = a3,
                },
                a2.appPage
            )

            instrumentation:stopTimerFlow("EagerProcess", a2, true)

            return true, a1
        end

        local v7 = if not a5 then a1 else tutils.deepCopy(a1)

        if a2.templateRegistry:shouldResolveTemplate(v7) then
            local props = v7.props

            if props and props.itemTemplateKey then
                if props.items then
                    for i, j in props.items do
                        if j.templateKey == nil then
                            j.templateKey = props.itemTemplateKey
                        end
                    end
                elseif props.item and props.item.templateKey == nil then
                    props.item.templateKey = props.itemTemplateKey
                end
            end

            if not a2.templateRegistry:resolveTemplateForConfig(v7, a2) then
                instrumentation:stopTimerFlow("EagerProcess", a2, true)
                return false, a1
            end
        end

        local componentType = v7.componentType

        if a2.componentDefinitions:getComponent(componentType) == nil then
            a2.dependencies.logger.reportError(
                SduiErrorType.NoComponentRegistered,
                {componentType = componentType, name = a3},
                a2.appPage
            )

            instrumentation:stopTimerFlow("EagerProcess", a2, true)

            return false, a1
        end

        local v8, v9 = validateInterface(v7, UiComponentInterface, false)

        if not v8 then
            a2.dependencies.logger.reportError(
                SduiErrorType.InvalidComponentConfig,
                {
                    message = ("(Eager) Invalid config for component. err: %*"):format(v9),
                    componentType = componentType,
                    name = a3,
                    value = v7,
                },
                a2.appPage
            )

            instrumentation:stopTimerFlow("EagerProcess", a2, true)

            return false, a1
        end

        if v7.props then
            v3, v4 = mapServerBindingProps(v7.props, ServerBindingPropMap)

            if v3 then
                for k, n in v3 do
                    v7.props[k] = n
                end
            end

            if v4 then
                a2.dependencies.logger.reportError(
                    SduiErrorType.UnmappedServerBindingProp,
                    {
                        componentType = componentType,
                        name = a3,
                        message = ("Unmapped PascalCase props detected: %*. These props will not reach the camelCase component."):format((table.concat(v4, ", "))),
                    },
                    a2.appPage
                )
            end
        end

        if not v7.__usageRecorded then
            recordV1ComponentUsage(a2.appPage, v7)

            v7.__usageRecorded = true
            SduiUsageRecorder.scheduleFlush()
        end

        if v7.props then
            parseProps(componentType, v7.props, a3, a2, a4, nil, SduiBuilderProcessingPhase.Eager)
        end

        if not v7.conditionalProps then
            v2, v6, v1 = a2, a3, a1
        else
            local v10, v11, v12
            local conditionalProps = v7.conditionalProps
            v4 = nil
            v5 = nil
            v2, v6, v12, v1 = a2, a3, a4, a1

            for m, i5 in conditionalProps, v4, v5 do
                v10, v11 = mapServerBindingProps(i5.propOverrides, ServerBindingPropMap)

                if v10 then
                    for i6, i7 in v10 do
                        i5.propOverrides[i6] = i7
                    end
                end

                if v11 then
                    v2.dependencies.logger.reportError(
                        SduiErrorType.UnmappedServerBindingProp,
                        {
                            componentType = componentType,
                            name = v6,
                            message = ("Unmapped PascalCase conditional props detected: %*. These props will not reach the camelCase component."):format((table.concat(v11, ", "))),
                        },
                        v2.appPage
                    )
                end

                parseProps(componentType, i5.propOverrides, v6, v2, v12, nil, SduiBuilderProcessingPhase.Eager)
            end
        end

        v3 = v2.componentDefinitions:getPropInterface(componentType)

        if v3 then
            local v13
            v5, v13 = validateInterface(v7.props, v3)

            if not v5 then
                v2.dependencies.logger.reportError(
                    SduiErrorType.InvalidProps,
                    {componentType = componentType, name = v6, message = v13},
                    v2.appPage
                )

                instrumentation:stopTimerFlow("EagerProcess", v2, true)

                return false, v1
            end
        end

        v7.__processed = true
        instrumentation:stopTimerFlow("EagerProcess", v2)

        return true, v7
    end,
}