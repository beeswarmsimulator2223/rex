-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentProp
-- Decompile time: 6.78 ms

local buildNestedComponentProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(Parent.ServiceContractsProto)

local Signals = require(Parent.Signals)
require(SduiCoreSystem.SduiBuilderTypes)

local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory
local buildConfigForComponent = (require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)).buildConfigForComponent
local buildInputsForNestedComponent = require(SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent)
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)

require(SduiCoreSystem.SduiComponentType)

function buildNestedComponentProp(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 49
    -- upvalues: SduiPropUtils (val), buildConfigForComponent (val), Signals (val), buildInputsForNestedComponent (val)
    -- upvalues: SduiParseHelpers (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), PropResultCategory (val), buildNestedComponentProp (val)
    -- types: a1: string, a7: boolean?
    local currentComponentType = a5.currentComponentType
    local currentParserName = a5.currentParserName

    if a1 ~= "literal" then
        if a1 == "conditional" then
            return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, buildNestedComponentProp, nil, not a7),
                PropResultCategory.PropSignal
        end

        error((("Could not build prop. Unknown propDefinitionType: %*"):format(a1)))

        return
    end

    local v1 = SduiPropUtils.resolveTemplateFromData(a2, a5)
    local v2 = if a2.inline_component == nil then
        buildConfigForComponent(
            v1,
            Signals.createComputed(function(a1)
                -- Line: 73
                -- upvalues: buildInputsForNestedComponent (upval), a4 (val), a2 (val), a3 (val), a5 (val)
                -- upvalues: SduiParseHelpers (upval), currentComponentType (val), currentParserName (val)
                -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
                -- upvalues: SduiErrors (upval)
                local u1 = {}
                local success, err = pcall(function()
                    -- Line: 75
                    -- upvalues: buildInputsForNestedComponent (upval), a4 (upval), a2 (upval), a3 (upval), a1 (val)
                    -- upvalues: u1 (val), a5 (upval)
                    buildInputsForNestedComponent(a4, a2.inputs, a3, a1, u1, a5)
                end)

                if not success then
                    local v1 = {
                        message = ("Failed to build inputs for nested component: %*"):format((SduiParseHelpers.stringifyValue(err))),
                        name = a5.debugName,
                        componentType = currentComponentType,
                        parserName = currentParserName,
                    }

                    if FFlagSduiErrorPaths then
                        addSduiErrorContextFields(v1, a5.errorContext)
                    end

                    SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)
                end

                return u1
            end),
            a5,
            a6,
            nil,
            nil,
            nil,
            if not FFlagSduiErrorPaths then nil else a2.roblox_component
        )
    else
        buildConfigForComponent(v1, a4, a5, a6, nil, a3)

    if a7 then
        return v2, PropResultCategory.Literal
    end

    return v2, PropResultCategory.NestedComponentConfig
end

return buildNestedComponentProp