-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildActionProp
-- Decompile time: 25.21 ms

local buildActionProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local createSduiErrorLogger = require(SduiCoreSystem.createSduiErrorLogger)
local getSduiActionHandlerRegistry = require(SduiCoreSystem.getSduiActionHandlerRegistry)
local getSduiServiceDependenciesStore = require(SduiCoreSystem.ClientBinding.getSduiServiceDependenciesStore)
local logActionTelemetry = require(SduiCoreSystem.Analytics.logActionTelemetry)

require(SduiCoreSystem.SduiBuilderTypes)

local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory
local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local buildPropTable = SduiClientBindingBuilder.buildPropTable
local SduiActionType = require(SduiCoreSystem.SduiActionType)
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)

require(SduiCoreSystem.SduiConfigTypes)
require(SduiCoreSystem.SduiComponentType)

local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiExperimentalComponent = require(Parent.SharedFlags).FFlagSduiExperimentalComponent

local function mergeTemplateParamsWithOverrides(a1, a2) -- Line: 39; types: a1: table?
    if typeof(a2) ~= "table" then
        return a1
    end

    local v1 = if not a1 then {} else table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

function buildActionProp(a1, a2, a3, a4, a5, a6)
    -- Line: 53
    -- upvalues: FFlagSduiExperimentalComponent (val), SduiActionType (val), ProtoVariableMapper (val)
    -- upvalues: getSduiActionHandlerRegistry (val), getSduiServiceDependenciesStore (val), FFlagSduiErrorPaths (val)
    -- upvalues: createSduiErrorLogger (val), SduiClientBindingBuilder (val), PropResultCategory (val)
    -- upvalues: buildPropTable (val), mergeTemplateParamsWithOverrides (val), logActionTelemetry (val)
    -- upvalues: SduiLogger (val), SduiErrors (val), SduiPropUtils (val), buildActionProp (val)
    -- types: a1: string
    local currentComponentType = a5.currentComponentType
    local currentParserName = a5.currentParserName

    if a1 ~= "value" then
        if a1 == "conditional" then
            return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, buildActionProp),
                PropResultCategory.PropSignal
        end

        error((("Could not build prop. Unknown propDefinitionType: %*"):format(a1)))

        return
    end

    local u8 = nil
    local success, err = pcall(function()
        -- Line: 66
        -- upvalues: a5 (val), a2 (val), FFlagSduiExperimentalComponent (upval), u8 (ref), SduiActionType (upval)
        -- upvalues: ProtoVariableMapper (upval), getSduiActionHandlerRegistry (upval)
        -- upvalues: getSduiServiceDependenciesStore (upval), FFlagSduiErrorPaths (upval), createSduiErrorLogger (upval)
        -- upvalues: SduiClientBindingBuilder (upval), a3 (val), a4 (val), a6 (val), PropResultCategory (upval)
        -- upvalues: buildPropTable (upval), mergeTemplateParamsWithOverrides (upval), logActionTelemetry (upval)
        local value
        local appPage = a5.appPage

        if typeof(a2) ~= "table" or not a2.kind then
            value = nil
        else
            value = a2.kind.value

            if not value then
                value = nil
            end
        end

        local experimental_type = if not FFlagSduiExperimentalComponent then
            nil
        else
            if not value then nil else value.experimental_type
        u8 = if not experimental_type then
            if not value then
                nil
            else
                if not value.action_type then
                    nil
                else
                    ProtoVariableMapper.mapActionTypeToLua(value.action_type)
        else
            SduiActionType[experimental_type]

        if not u8 then
            error((("Could not map actionType: %*"):format(experimental_type or value and value.action_type)))
        end

        local u48 = getSduiActionHandlerRegistry().getActionHandlerConfig(u8)

        if not u48 then
            error((("Could not find action for actionType: %*"):format(u8)))
        end

        return function(a1, a2_2, a3_2)
            -- Line: 98
            -- upvalues: getSduiServiceDependenciesStore (upval), appPage (val), FFlagSduiErrorPaths (upval)
            -- upvalues: createSduiErrorLogger (upval), a5 (upval), u8 (upval), a2 (upval)
            -- upvalues: SduiClientBindingBuilder (upval), a3 (upval), a4 (upval), a6 (upval)
            -- upvalues: PropResultCategory (upval), value (val), buildPropTable (upval)
            -- upvalues: mergeTemplateParamsWithOverrides (upval), logActionTelemetry (upval), u48 (val)
            -- types: a2_2: userdata?
            local v1, v2, v3
            local v4 = getSduiServiceDependenciesStore().getDependencies(appPage)

            if FFlagSduiErrorPaths and v4 and v4.logger then
                v1 = table.clone(v4)
                v1.logger = createSduiErrorLogger(v4.logger, a5.errorContext, u8)
                v4 = v1
            end

            v1 = {}
            v1.dependencies = v4
            v1.appPage = appPage
            v1.configKey = a5.configKey
            local data = nil

            if a2 and a2.telemetry_handler then
                local telemetry_handler = a2.telemetry_handler

                if telemetry_handler.kind and telemetry_handler.kind.type then
                    local v5
                    v5, v2 = SduiClientBindingBuilder.buildProp(telemetry_handler, a3, a4, a5, a6)
                    data = if v2 ~= PropResultCategory.PropSignal then v5 else v5(false).data
                end
            end

            local data_2 = nil

            if a2 and a2.skip_unified_logging then
                local skip_unified_logging = a2.skip_unified_logging

                if skip_unified_logging.kind and skip_unified_logging.kind.type then
                    v2, v3 = SduiClientBindingBuilder.buildProp(skip_unified_logging, a3, a4, a5, a6)
                    data_2 = if v3 ~= PropResultCategory.PropSignal then v2 else v2(false).data
                end
            end

            local action_params = value and value.action_params
            v2 = {}
            v2.actionType = u8
            v2.telemetryHandler = data
            v2.skipUnifiedLogging = data_2
            v3 = nil

            if action_params and next(action_params) then
                local v6, v7 = buildPropTable(action_params, a3, a4, a5, a6)

                if v7 then
                    for i, j in v7 do
                        v6[i] = j(false).data
                    end
                end

                v3 = v6
            end

            v2.actionParams = mergeTemplateParamsWithOverrides(v3, a3_2)
            logActionTelemetry(data, u48, v2, a6, v1)

            if u48.handler then
                return u48.handler(v2, a6, v1, a2_2)
            end
        end
    end)

    if success then
        return err, PropResultCategory.Literal
    end

    local Failed = PropResultCategory.Failed

    return function(a1, a2, a3)
        -- Line: 189
        -- upvalues: SduiLogger (upval), SduiErrors (upval), u8 (ref), currentComponentType (val)
        -- upvalues: currentParserName (val)
        -- types: a2: userdata?
        SduiLogger.reportCounter(
            SduiErrors.SduiCounterName.ExecutedInvalidAction,
            {name = u8, componentType = currentComponentType, parserName = currentParserName}
        )
    end, Failed, err
end

return buildActionProp