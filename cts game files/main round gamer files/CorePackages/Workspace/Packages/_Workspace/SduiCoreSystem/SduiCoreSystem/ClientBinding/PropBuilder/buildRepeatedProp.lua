-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildRepeatedProp
-- Decompile time: 6.27 ms

local buildRepeatedProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Signals = require(Parent.Signals)
local tutils = require(Parent.tutils)
local DataStatus = require(Parent.DataHydration).DataHydrationTypes.DataStatus
local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory

require(SduiCoreSystem.SduiBuilderTypes)

local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)

require(SduiCoreSystem.SduiComponentType)

local FFlagSduiArrayMapEmptyWhileHydrationNotReady = (require(Parent.SharedFlags)).FFlagSduiArrayMapEmptyWhileHydrationNotReady

function buildRepeatedProp(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 38
    -- upvalues: SduiPropUtils (val), SduiClientBindingBuilder (val), PropResultCategory (val), Signals (val)
    -- upvalues: FFlagSduiArrayMapEmptyWhileHydrationNotReady (val), DataStatus (val), SduiParseHelpers (val)
    -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: tutils (val), buildRepeatedProp (val)
    -- types: a1: string, a7: function?
    local currentComponentType = a5.currentComponentType
    local currentParserName = a5.currentParserName

    if a1 == "literal" then
        if typeof(a2) ~= "table" then
            error("buildRepeatedProp: propDefinitionValue must be a table for literal type")
        end

        local array = a2.array

        if array == nil then
            error("buildRepeatedProp: wrapper message must have 'array' field")
        end

        if typeof(array) ~= "table" then
            error("buildRepeatedProp: array field must be a table/array")
        end

        return SduiPropUtils.generateTablePropSignalValue(array, a3, a5, a6, a4, SduiClientBindingBuilder.buildPropTable, a7),
            PropResultCategory.PropSignal
    end

    if a1 == "binding_path" then
        return SduiPropUtils.generateDynamicBindingPropValue(
            a2,
            a3,
            a5,
            a4,
            function(a1, a2)
                -- Line: 78
                -- upvalues: SduiClientBindingBuilder (upval), a3 (val), a4 (val), a5 (val), a6 (val)
                -- upvalues: SduiPropUtils (upval)
                -- types: a1: table
                local v1, v2, v3 = SduiClientBindingBuilder.buildPropTable(a1, a3, a4, a5, a6)
                return SduiPropUtils.resolveTablePropValue(a2, v1, v2, v3, a3, a5, a6, a4, SduiClientBindingBuilder.buildPropTable)
            end
        ), PropResultCategory.PropSignal
    end

    if a1 ~= "array_map" then
        if a1 == "conditional" then
            return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, buildRepeatedProp, a7),
                PropResultCategory.PropSignal
        end

        return nil, PropResultCategory.Failed
    end

    local kind = a2.kind

    if kind then
        kind = a2.kind.type
    end

    local kind_2 = a2.kind

    if kind_2 then
        kind_2 = a2.kind.value
    end

    local item_hydration_specs = a2.item_hydration_specs
    local field_map = a2.field_map

    if field_map == nil then
        error("buildRepeatedProp array_map: missing field_map")
    end

    return Signals.createComputed(
        function(a1)
            -- Line: 118
            -- upvalues: SduiPropUtils (upval), kind (val), kind_2 (val), a3 (val), a4 (val), a5 (val)
            -- upvalues: FFlagSduiArrayMapEmptyWhileHydrationNotReady (upval), DataStatus (upval)
            -- upvalues: item_hydration_specs (val), field_map (val), a6 (val), SduiClientBindingBuilder (upval)
            -- upvalues: SduiParseHelpers (upval), currentComponentType (val), currentParserName (val)
            -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
            -- upvalues: SduiErrors (upval)
            local success, err = pcall(function()
                -- Line: 119
                -- upvalues: SduiPropUtils (upval), kind (upval), kind_2 (upval), a1 (val), a3 (upval), a4 (upval)
                -- upvalues: a5 (upval), FFlagSduiArrayMapEmptyWhileHydrationNotReady (upval), DataStatus (upval)
                -- upvalues: item_hydration_specs (upval), field_map (upval), a6 (upval)
                -- upvalues: SduiClientBindingBuilder (upval)
                local v1, v2 = SduiPropUtils.resolveSourceArray(kind, kind_2, a1, a3, a4, a5)

                if FFlagSduiArrayMapEmptyWhileHydrationNotReady
                    and v1 == nil
                    and v2 == DataStatus.NotReady then
                    return {}
                end

                if v1 == nil then
                    error("buildRepeatedProp array_map: source array resolved to nil")
                end

                return SduiPropUtils.mapArrayWithFieldMap(
                    v1,
                    item_hydration_specs or {},
                    field_map,
                    a5,
                    a6,
                    a1,
                    SduiClientBindingBuilder.buildPropTable
                )
            end)

            if success then
                return {data = err}
            end

            local v1 = {
                message = ("Failed to build array_map: %*"):format((SduiParseHelpers.stringifyValue(err))),
                name = a5.debugName,
                componentType = currentComponentType,
                parserName = currentParserName,
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v1, a5.errorContext)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)

            return {data = {}}
        end,
        tutils.shallowEqual
    ), PropResultCategory.PropSignal
end

return buildRepeatedProp