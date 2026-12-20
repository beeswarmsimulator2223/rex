-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.createBuilderConfig
-- Decompile time: 13.55 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.ServiceContractsProto)

local getPropBuilder = require(SduiCoreSystem.ClientBinding.PropBuilder.getPropBuilder)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local FFlagSduiSharedLocalizedLiterals = require(Parent.SharedFlags).FFlagSduiSharedLocalizedLiterals
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

local function getLocalizedLiteralResolver(a1, a2, a3)
    -- Line: 18
    -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: FFlagSduiSharedLocalizedLiterals (val)
    -- types: a1: table?, a2: string, a3: function
    return function(a1_2, a2_2)
        -- Line: 23
        -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
        -- upvalues: SduiErrors (upval), a2 (val), FFlagSduiSharedLocalizedLiterals (upval), a3 (val), a1 (val)
        -- types: a1_2: table?
        if typeof(a1_2) == "table" and a1_2.map_key then
            local map_key = a1_2.map_key
            local v1 = if not FFlagSduiSharedLocalizedLiterals then
                a1 and a1[map_key]
            else
                a3(map_key)

            if v1 == nil then
                local v2 = {
                    message = ("Could not find localized literal for mapKey: %*, namespace: %*, key: %*"):format(tostring(map_key), a1_2.namespace, a1_2.key),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v2, a2_2)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToResolveLocalizedLiteral, v2, a2)
            end

            return v1
        end

        local v3 = {
            message = ("Invalid translationRef: expected table with map_key, got %*"):format((typeof(a1_2))),
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v3, a2_2)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToResolveLocalizedLiteral, v3, a2)

        return nil
    end
end

return function(a1)
    -- Line: 70
    -- upvalues: FFlagSduiErrorPaths (val), getPropBuilder (val), FFlagSduiSharedLocalizedLiterals (val)
    -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- types: a1: table
    local v1 = {
        appPage = a1.appPage,
        debugName = a1.debugName,
        getTemplateForRobloxComponent = a1.getTemplateForRobloxComponent,
        getTemplateIdForRCT = if not FFlagSduiErrorPaths then nil else a1.getTemplateIdForRCT,
        getPropBuilder = getPropBuilder,
    }
    local localizedLiterals = a1.localizedLiterals
    local appPage = a1.appPage
    local getLocalizedLiteral = if not FFlagSduiSharedLocalizedLiterals then nil else a1.getLocalizedLiteral

    function v1.resolveLocalizedLiteral(a1, a2)
        -- Line: 23
        -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
        -- upvalues: SduiErrors (upval), appPage (val), FFlagSduiSharedLocalizedLiterals (upval)
        -- upvalues: getLocalizedLiteral (val), localizedLiterals (val)
        -- types: a1: table?
        if typeof(a1) == "table" and a1.map_key then
            local map_key = a1.map_key
            local v1 = if not FFlagSduiSharedLocalizedLiterals then
                localizedLiterals and localizedLiterals[map_key]
            else
                getLocalizedLiteral(map_key)

            if v1 == nil then
                local v2 = {
                    message = ("Could not find localized literal for mapKey: %*, namespace: %*, key: %*"):format(tostring(map_key), a1.namespace, a1.key),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v2, a2)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToResolveLocalizedLiteral, v2, appPage)
            end

            return v1
        end

        local v3 = {
            message = ("Invalid translationRef: expected table with map_key, got %*"):format((typeof(a1))),
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v3, a2)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToResolveLocalizedLiteral, v3, appPage)

        return nil
    end

    v1.configKey = a1.configKey

    return v1
end