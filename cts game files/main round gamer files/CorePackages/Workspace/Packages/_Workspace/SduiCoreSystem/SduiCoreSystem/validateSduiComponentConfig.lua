-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.validateSduiComponentConfig
-- Decompile time: 1.63 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiComponentType = require(SduiCoreSystem.SduiComponentType)
local SduiConfigTypes = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorType = (require(SduiCoreSystem.SduiErrors)).SduiErrorType
local UiComponentInterface = SduiConfigTypes.UiComponentInterface
local validateInterface = require(SduiCoreSystem.validateInterface)

return function(a1, a2)
    -- Line: 19
    -- upvalues: SduiErrorType (val), validateInterface (val), UiComponentInterface (val), SduiComponentType (val)
    -- types: a2: boolean?
    if a1 == nil then
        return false, {errorType = SduiErrorType.NilComponentConfig}
    end

    assert(a1, "componentConfig must exist")

    local v1, v2 = validateInterface(a1, UiComponentInterface, a2)

    if not v1 then
        return false, {errorType = SduiErrorType.InvalidComponentConfig, message = v2}
    end

    if SduiComponentType[a1.componentType] ~= nil then
        return true
    end

    return false, {errorType = SduiErrorType.ComponentTypeNotRecognized}
end