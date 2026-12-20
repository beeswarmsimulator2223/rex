-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateDynamicHeadData
-- Decompile time: 2.90 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local u21 = game:DefineFastInt("UGCValidateFacialBoundsScale", 120) / 100
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEngineFeatureEngineUGCValidateMinMaxMeshSizeAcrossAllFacs = require(Parent.flags.getEngineFeatureEngineUGCValidateMinMaxMeshSizeAcrossAllFacs)

local function validateFacialBounds(a1, a2)
    -- Line: 27
    -- upvalues: pcallDeferred (val), getExpectedPartSize (val), getEditableMeshFromContext (val)
    -- upvalues: UGCValidationService (val), u21 (val)
    -- types: a1: userdata
    local isServer = a2.isServer
    local v1, v2 = pcallDeferred(
        function()
            -- Line: 33
            -- upvalues: getExpectedPartSize (upval), a1 (val), a2 (val), getEditableMeshFromContext (upval)
            -- upvalues: UGCValidationService (upval), u21 (upval)
            local v1 = getExpectedPartSize(a1, a2)
            local v2, v3 = getEditableMeshFromContext(a1, "MeshId", a2)

            if not v2 then
                error("Failed to retrieve MeshContent")
            end

            return UGCValidationService:ValidateEditableMeshFacialBounds(v3, u21, v1)
        end,
        a2
    )

    if v1 then
        if not v2 then
            return false,
                {
                    string.format("DynamicHead (%s) when emoting surpasses the expected bounding box", a1:GetFullName()),
                }
        end

        return true
    end

    local v3 = string.format("Failed to load mesh data for '%s'. Make sure the mesh exists and try again.", a1:GetFullName())

    if isServer ~= nil and isServer then
        error(v3)
    end

    return false, {v3}
end

return function(a1, a2)
    -- Line: 67
    -- upvalues: FailureReasonsAccumulator (val), getEngineFeatureEngineUGCValidateMinMaxMeshSizeAcrossAllFacs (val)
    -- upvalues: validateFacialBounds (val), Analytics (val)
    -- types: a1: userdata
    local v1 = tick()
    local v2 = FailureReasonsAccumulator.new()

    if not getEngineFeatureEngineUGCValidateMinMaxMeshSizeAcrossAllFacs() then
        v2:updateReasons((validateFacialBounds(a1, a2)))
    end

    Analytics.recordScriptTime(script.Name, v1, a2)

    return v2:getFinalResults()
end