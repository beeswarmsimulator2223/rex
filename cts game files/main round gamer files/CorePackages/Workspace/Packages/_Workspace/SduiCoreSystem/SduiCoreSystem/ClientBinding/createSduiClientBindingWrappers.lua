-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.createSduiClientBindingWrappers
-- Decompile time: 91.49 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiSignalStateNoStaleRead = require(Parent.SharedFlags).FFlagSduiSignalStateNoStaleRead
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local tutils = require(Parent.tutils)
local compareSduiProps = require(SduiCoreSystem.compareSduiProps)
local SduiErrorType = require(SduiCoreSystem.SduiErrors).SduiErrorType

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)
require(SduiCoreSystem.SduiComponentType)

local getSduiComponentRegistry = require(SduiCoreSystem.getSduiComponentRegistry)
local validateInterface = require(SduiCoreSystem.validateInterface)
local useCurrentSignalState = require(SduiCoreSystem.useCurrentSignalState)
local createSduiErrorLogger = require(SduiCoreSystem.createSduiErrorLogger)

local function SduiErrorComponent(a1) -- Line: 26; upvalues: React (val)
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(0, 100, 0, 100)}
    )
end

local u55 = {}

local function useComponentSduiContext(a1) -- Line: 35; upvalues: React (val), createSduiErrorLogger (val), u55 (val)
    local sduiContext = a1.sduiContext
    local errorContext = a1.componentConfig.errorContext

    return React.useMemo(
        function()
            -- Line: 38
            -- upvalues: sduiContext (val), createSduiErrorLogger (upval), errorContext (val), u55 (upval)
            local v1 = table.clone(sduiContext)
            v1.dependencies = table.clone(sduiContext.dependencies)
            local v2 = errorContext or u55
            v1.dependencies.logger = createSduiErrorLogger(sduiContext.dependencies.logger, v2)

            return v1
        end,
        {sduiContext, errorContext}
    )
end

local function buildWrappedComponent(a1, a2, a3, a4)
    -- Line: 55
    -- upvalues: u55 (val), React (val), getSduiComponentRegistry (val), SduiErrorType (val), SduiErrorComponent (val)
    -- upvalues: validateInterface (val)
    -- types: a1: function, a4: table?
    local v1, v2, v3, v4, v5, v6, v7
    local componentType = a2.componentConfig.componentType

    if a2.localAnalyticsData then
        a2.componentConfig.analyticsContext.setLocalAnalyticsData(a2.localAnalyticsData)
    end

    local v8 = if not a2.componentConfig.props then
        {}
    else
        table.clone(a2.componentConfig.props)
    local nestedComponentConfigListPropSignalNames = if not a2.componentConfig.nestedComponentConfigListPropSignalNames then
        u55
    else
        a2.componentConfig.nestedComponentConfigListPropSignalNames

    if a4 then
        for i, j in a4 do
            if not j.isNestedComponentConfig and not nestedComponentConfigListPropSignalNames[i] then
                v8[i] = j.data
            end
        end
    end

    if a2.extraLocalProps then
        for k, n in a2.extraLocalProps do
            v8[k] = n
        end
    end

    v8.componentConfig = a2.componentConfig
    v8.sduiContext = a3
    v8.debugName = a2.debugName
    v8.analyticsContext = a2.componentConfig.analyticsContext
    local v9 = nil

    if not a4 then
        v2 = a2
    else
        v7 = nil
        v3 = nil
        v2, v1, v5, v6 = a2, a1, a3, a4

        for m, i5 in a4, v7, v3 do
            if i5.isNestedComponentConfig then
                if v9 == nil then
                    v9 = if not v2.componentConfig.nestedComponentConfigs then
                        {}
                    else
                        table.clone(v2.componentConfig.nestedComponentConfigs)
                end

                v9[m] = i5.data
            end
        end
    end

    v9 = v9 or v2.componentConfig.nestedComponentConfigs

    if v9 then
        local createElement, v10

        for i6, i7 in v9 do
            v4 = v1(i7)
            createElement = React.createElement
            v10 = {
                sduiContext = v5,
                componentConfig = i7,
                debugName = ("%*.%*"):format(v2.debugName, i6),
            }
            v8[i6] = (createElement(v4, v10))
        end
    end

    if v6 and next(nestedComponentConfigListPropSignalNames) then
        local componentType_2, data, v11, v12, v13
        v7 = nil
        v3 = nil

        for i8 in nestedComponentConfigListPropSignalNames, v7, v3 do
            v4 = v6[i8]

            if v4 then
                data = v4.data

                if data then
                    v11 = {}

                    for i9, i10 in data do
                        v12 = v1(i10)
                        componentType_2 = i10.componentType
                        v13 = ("%*_%*_%*"):format(i8, i9, componentType_2)
                        v11[v13] = (React.createElement(
                            v12,
                            {
                                sduiContext = v5,
                                componentConfig = i10,
                                extraLocalProps = {layoutOrder = i9},
                                debugName = ("%*.%*[%*]"):format(v2.debugName, i8, i9),
                            }
                        ))
                    end

                    v8[i8] = v11
                end
            end
        end
    end

    local v14 = getSduiComponentRegistry().getComponentDefinition(componentType)
    local component = v14 and v14.component or nil

    if component == nil then
        v5.dependencies.logger.reportError(
            SduiErrorType.NoComponentRegistered,
            {componentType = componentType, name = v2.debugName},
            v5.appPage
        )
        return React.createElement(SduiErrorComponent)
    end

    local propInterface = v14 and v14.propInterface

    if propInterface and not validateInterface(v8, propInterface) then
        return nil
    end

    return React.createElement(component, v8)
end

return function(a1)
    -- Line: 184
    -- upvalues: React (val), FFlagSduiErrorPaths (val), useComponentSduiContext (val), buildWrappedComponent (val)
    -- upvalues: compareSduiProps (val), Signals (val), tutils (val), FFlagSduiSignalStateNoStaleRead (val)
    -- upvalues: useCurrentSignalState (val), SignalsReact (val)
    -- types: a1: function
    return {
        SduiClientBindingThinWrapper = React.memo(
            function(a1_2)
                -- Line: 190
                -- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), buildWrappedComponent (upval)
                -- upvalues: a1 (val)
                local sduiContext = a1_2.sduiContext

                if FFlagSduiErrorPaths then
                    sduiContext = useComponentSduiContext(a1_2)
                end

                return buildWrappedComponent(a1, a1_2, sduiContext)
            end,
            compareSduiProps
        ),
        SduiDataBindingWrapper = React.memo(
            function(a1_2)
                -- Line: 200
                -- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), React (upval)
                -- upvalues: Signals (upval), tutils (upval), FFlagSduiSignalStateNoStaleRead (upval)
                -- upvalues: useCurrentSignalState (upval), SignalsReact (upval), buildWrappedComponent (upval)
                -- upvalues: a1 (val)
                local sduiContext = a1_2.sduiContext

                if FFlagSduiErrorPaths then
                    sduiContext = useComponentSduiContext(a1_2)
                end

                local propSignals = a1_2.componentConfig.propSignals
                local isComponentFilteredSignal = a1_2.componentConfig.isComponentFilteredSignal
                local extraLocalPropSignals = a1_2.extraLocalPropSignals
                local useMemo = React.useMemo
                local v1 = {
                    propSignals,
                    isComponentFilteredSignal,
                    extraLocalPropSignals,
                    a1_2.componentConfig.componentType,
                }
                local v2 = useMemo(
                    function()
                        -- Line: 211
                        -- upvalues: propSignals (val), isComponentFilteredSignal (val), extraLocalPropSignals (val)
                        -- upvalues: Signals (upval), tutils (upval)
                        assert(propSignals or isComponentFilteredSignal or extraLocalPropSignals, "propSignals, isComponentFilteredSignal, or extraLocalPropSignals must exist")
                        return Signals.createComputed(
                            function(a1)
                                -- Line: 216
                                -- upvalues: propSignals (upval), extraLocalPropSignals (upval)
                                -- upvalues: isComponentFilteredSignal (upval)
                                local v1 = {}

                                if propSignals then
                                    for i, j in propSignals do
                                        v1[i] = (j(a1))
                                    end
                                end

                                if extraLocalPropSignals then
                                    local v2

                                    for k, n in extraLocalPropSignals do
                                        v2 = {data = n(a1)}
                                        v1[k] = v2
                                    end
                                end

                                if isComponentFilteredSignal
                                    and isComponentFilteredSignal(a1).data == true then
                                    v1.__isComponentFiltered = true
                                end

                                return v1
                            end,
                            tutils.shallowEqual
                        )
                    end,
                    v1
                )
                local v3 = if not FFlagSduiSignalStateNoStaleRead then
                    SignalsReact.useSignalState(v2)
                else
                    useCurrentSignalState(v2)

                if v3.__isComponentFiltered == true then
                    return nil
                end

                return buildWrappedComponent(a1, a1_2, sduiContext, v3)
            end,
            compareSduiProps
        ),
    }
end