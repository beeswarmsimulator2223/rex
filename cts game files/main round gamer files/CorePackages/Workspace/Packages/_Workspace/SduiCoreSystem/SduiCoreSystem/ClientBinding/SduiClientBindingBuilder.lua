-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiClientBindingBuilder
-- Decompile time: 28.19 ms

local buildProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Signals = require(Parent.Signals)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local buildDataBindingSourcesForTemplate = require(SduiCoreSystem.ClientBinding.buildDataBindingSourcesForTemplate)
local buildAnalyticsContextForClientBinding = require(SduiCoreSystem.ClientBinding.buildAnalyticsContextForClientBinding)

require(SduiCoreSystem.SduiBuilderTypes)

local SduiComponentType = require(SduiCoreSystem.SduiComponentType)
local PropResultCategory = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes).PropResultCategory
local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiExperimentalComponent = SharedFlags.FFlagSduiExperimentalComponent
local FFlagSduiErrorPaths = SharedFlags.FFlagSduiErrorPaths
local FFlagSduiPreloadImageClientHint = SharedFlags.FFlagSduiPreloadImageClientHint
local SduiConfigTraits = if not FFlagSduiPreloadImageClientHint then
    nil
else
    require(SduiCoreSystem.ClientBinding.SduiConfigTraits)

function buildProp(a1, a2, a3, a4, a5, a6)
    -- Line: 38
    -- upvalues: FFlagSduiExperimentalComponent (val), buildProp (val)
    -- types: a6: string?
    local v1

    if a1.oneof_prop and a1.oneof_prop.value then
        local v2 = a6

        if FFlagSduiExperimentalComponent then
            local prop_builder = a1.prop_builder

            if prop_builder ~= nil then
                v2 = prop_builder
            end
        end

        return buildProp(a1.oneof_prop.value, a2, a3, a4, a5, v2)
    end

    if typeof(a1) == "table" and a1.descriptor == nil then
        return a4.getPropBuilder("ContainerProp")(nil, a1, a2, a3, a4, a5)
    end

    local kind = a1 and a1.kind and a1.kind.type

    if kind == nil then
        error("No propDefinitionType provided")
    end

    if a1.descriptor == nil then
        error((("No propDefinitionType descriptor provided for %*"):format(kind)))
    end

    local name = a1.descriptor.name
    local v3 = FFlagSduiExperimentalComponent and a6 ~= nil
    a4.currentParserName = if not v3 then name else a6
    local v4 = a4.getPropBuilder(v1, v3)
    local kind_2 = a1.kind and a1.kind.value

    if kind_2 == nil then
        error((("No propDefinitionValue provided for %*"):format(kind)))
    end

    local v5, v6, v7 = v4(kind, kind_2, a2, a3, a4, a5)

    return v5, v6, v7
end

local function buildPropTable(a1, a2, a3, a4, a5)
    -- Line: 109
    -- upvalues: ProtoVariableMapper (val), buildProp (val), PropResultCategory (val), FFlagSduiErrorPaths (val)
    -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    local err, success, v1
    local u84 = {}

    if a1 == nil then
        error("Attempt to buildPropTable with nil")
    end

    local currentComponentType = a4.currentComponentType
    local u86 = nil
    local u87 = nil
    local u88 = nil
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        local u36 = ProtoVariableMapper.mapPropName(i)
        success, err = pcall(function()
            -- Line: 128
            -- upvalues: buildProp (upval), j (val), a2 (val), a3 (val), a4 (val), a5 (val), PropResultCategory (upval)
            -- upvalues: u86 (ref), u36 (val), u87 (ref), u88 (ref), u84 (val), currentComponentType (val)
            -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
            -- upvalues: SduiErrors (upval)
            local v1
            local v2, v3, v4 = buildProp(j, a2, a3, a4, a5)

            if v3 == PropResultCategory.PropSignal then
                if u86 == nil then
                    u86 = {}
                end

                u86[u36] = v2

                return
            end

            if v3 == PropResultCategory.NestedComponentConfig then
                if u87 == nil then
                    u87 = {}
                end

                u87[u36] = v2

                return
            end

            if v3 == PropResultCategory.NestedComponentConfigListPropSignal then
                if u86 == nil then
                    u86 = {}
                end

                u86[u36] = v2

                if u88 == nil then
                    u88 = {}
                end

                u88[u36] = true

                return
            end

            if v3 == PropResultCategory.Failed then
                u84[u36] = v2
                v1 = {
                    message = ("ClientBinding - failed to build prop %*: %*, %*"):format(u36, v2, v4),
                    propName = ("%*"):format(u36),
                    name = a4.debugName,
                    componentType = currentComponentType,
                    parserName = j.descriptor.name,
                    value = j,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, a4.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a4.appPage)

                return
            end

            if v3 == PropResultCategory.Literal then
                u84[u36] = v2
                return
            end

            v1 = {
                message = ("ClientBinding - unexpected propResultCategory: %*. %*: %*, %*"):format(v3, u36, v2, v4),
                propName = ("%*"):format(u36),
                name = a4.debugName,
                componentType = currentComponentType,
                parserName = j.descriptor.name,
                value = j,
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v1, a4.errorContext)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a4.appPage)

            u84[u36] = v2
        end)

        if not success then
            v1 = {
                message = ("ClientBinding - failed to build prop %*: %*. %*"):format(u36, err, err),
                propName = ("%*"):format(u36),
                name = a4.debugName,
                componentType = currentComponentType,
                parserName = j.descriptor.name,
                value = j,
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v1, a4.errorContext)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a4.appPage)
        end
    end

    local v4 = u88

    return u84, u86, u87, v4
end

local u64 = {}

function u64.__index(a1, a2) -- Line: 214
    if a2 == "analyticsData" then
        return a1.analyticsContext and a1.analyticsContext.analyticsData
    end

    return nil
end

local function resolveComponentType(a1)
    -- Line: 223
    -- upvalues: FFlagSduiExperimentalComponent (val), SduiComponentType (val), ProtoVariableMapper (val)
    if not FFlagSduiExperimentalComponent then
        local shared_2 = a1.shared and a1.shared.component_type

        if not shared_2 then
            error("Could not determine ui component type")
        end

        return (ProtoVariableMapper.mapUiComponentTypeToLua(shared_2))
    end

    local v1 = nil

    if not a1.experimental_type then
        local shared = a1.shared and a1.shared.component_type

        if shared then
            v1 = ProtoVariableMapper.mapUiComponentTypeToLua(shared)
        end
    else
        v1 = SduiComponentType[a1.experimental_type]
    end

    if not v1 then
        error("Could not determine ui component type")
    end

    return v1
end

return {
    buildPropTable = buildPropTable,
    buildProp = buildProp,
    buildConfigForComponent = function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 247
        -- upvalues: resolveComponentType (val), FFlagSduiErrorPaths (val), Signals (val)
        -- upvalues: buildDataBindingSourcesForTemplate (val), SduiParseHelpers (val), addSduiErrorContextFields (val)
        -- upvalues: SduiLogger (val), SduiErrors (val), FFlagSduiPreloadImageClientHint (val), SduiConfigTraits (val)
        -- upvalues: u64 (val), buildPropTable (val), buildAnalyticsContextForClientBinding (val), buildProp (val)
        -- upvalues: PropResultCategory (val)
        -- types: a7: table?, a8: string?, a9: string?
        local u188, v1, v2, v3, v4, v5, v6

        if not a1 or not next(a1) then
            error("Attempt to buildConfigForComponent with nil template")
        end

        local value = a1.kind.value
        local u21 = resolveComponentType(value)
        local u29 = nil

        if FFlagSduiErrorPaths then
            u29 = a7 or {}
            local errorContext = a3.errorContext
            local fullName = if not errorContext then a3.appPage else errorContext.fullName
            local rctPath = if not errorContext then nil else errorContext.rctPath
            local type = a8 or u21 or a1.kind.type
            v2 = {}
            v3 = if not a9 then
                ("%*.%*"):format(fullName, type)
            else
                if a9 == "" then
                    ("%*.%*"):format(fullName, type)
                else
                    ("%*.%*[%*]"):format(fullName, type, a9)
            v2.fullName = v3
            v2.rctPath = if not a8 then
                rctPath
            else
                if not rctPath then a8 else ("%*.%*"):format(rctPath, a8)
            v2.templateId = if not a8 then
                errorContext and errorContext.templateId
            else
                a3.getTemplateIdForRCT and a3.getTemplateIdForRCT(a8)
            u29.errorContext = v2
            a3 = table.clone(a3)
            a3.errorContext = u29.errorContext
        end

        a3.currentComponentType = u21

        if a6 == nil then
            local data

            if not value.shared then
                data = {}
            else
                data = value.shared.data

                if not data then
                    data = {}
                end
            end

            u188 = Signals.createComputed(function(a1)
                -- Line: 305
                -- upvalues: buildDataBindingSourcesForTemplate (upval), a2 (val), data (val), a3 (ref), u21 (val)
                -- upvalues: SduiParseHelpers (upval), FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval)
                -- upvalues: SduiLogger (upval), SduiErrors (upval)
                local success, err = pcall(function()
                    -- Line: 306
                    -- upvalues: buildDataBindingSourcesForTemplate (upval), a2 (upval), a1 (val), data (upval)
                    return buildDataBindingSourcesForTemplate(a2(a1), data)
                end)

                if success then
                    return err
                end

                local v1 = {
                    name = a3.debugName,
                    componentType = u21,
                    message = SduiParseHelpers.stringifyValue(err),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, a3.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToBuildBindingSources, v1, a3.appPage)

                return {}
            end)
        else
            u188 = a6
        end

        if not FFlagSduiErrorPaths then
            u29 = a7 or {}
        end

        u29.__processed = true
        u29.__isClientBinding = true
        u29.componentType = u21

        if FFlagSduiPreloadImageClientHint then
            SduiConfigTraits.stampTraits(u29, a1)
        end

        local v7 = u29
        setmetatable(v7, u64)

        local v8 = nil
        v7 = nil

        if value.shared and value.shared.analytics_data then
            v1, v2 = buildPropTable(value.shared.analytics_data, u188, a2, a3, nil)
            v8 = v1
            v7 = v2
        end

        u29.analyticsContext = buildAnalyticsContextForClientBinding(v8, v7, a4, a3)

        if value.props then
            local v9
            v4, v5, v9, v6 = buildPropTable(value.props, u188, a2, a3, u29.analyticsContext)
            u29.props = v4
            v1 = v5
            v2 = v9
            v3 = v6

            if v1 ~= nil and next(v1) then
                u29.propSignals = v1
            end

            if v2 ~= nil and next(v2) then
                u29.nestedComponentConfigs = v2
            end

            if v3 ~= nil and next(v3) then
                u29.nestedComponentConfigListPropSignalNames = v3
            end
        end

        if value.shared and value.shared.is_component_filtered then
            local err, success
            local is_component_filtered = value.shared.is_component_filtered
            success, err, v4, v5 = pcall(function()
                -- Line: 382
                -- upvalues: buildProp (upval), is_component_filtered (val), u188 (ref), a2 (val), a3 (ref), u29 (ref)
                return buildProp(is_component_filtered, u188, a2, a3, u29.analyticsContext)
            end)

            if not success or v5 or v4 == PropResultCategory.Failed then
                v6 = SduiParseHelpers.stringifyValue(is_component_filtered)
                local v10 = {
                    message = ("Failed to build is_component_filtered prop: %*"):format(if not v5 then SduiParseHelpers.stringifyValue(err) else SduiParseHelpers.stringifyValue(v5)),
                    name = a3.debugName,
                    componentType = u21,
                    value = v6,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v10, a3.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v10, a3.appPage)
            elseif v4 == PropResultCategory.PropSignal then
                u29.isComponentFilteredSignal = err
            elseif v4 == PropResultCategory.Literal then
                function u29.isComponentFilteredSignal() -- Line: 411; upvalues: err (val)
                    return {data = err}
                end
            end
        end

        return u29
    end,
}