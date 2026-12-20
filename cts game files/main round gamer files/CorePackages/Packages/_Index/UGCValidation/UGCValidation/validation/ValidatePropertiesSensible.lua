-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.ValidatePropertiesSensible
-- Decompile time: 2.55 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local util = Parent.util
local FailureReasonsAccumulator = require(util.FailureReasonsAccumulator)

require(util.Types)

local getFIntUGCValidateMaxHSRDataLen = require(Parent.flags.getFIntUGCValidateMaxHSRDataLen)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local v1 = {}
local u27 = nil

local function createPropertyLengthRestrictions()
    -- Line: 23
    -- upvalues: u27 (ref), getFIntUGCValidateMaxHSRDataLen (val)
    if u27 then
        return
    end

    u27 = {HiddenSurfaceRemovalAsset = {HSRData = getFIntUGCValidateMaxHSRDataLen()}}
end

function v1.resetPropertyLengthRestrictions() -- Line: 33; upvalues: u27 (ref)
    u27 = nil
end

local function validateIndividual(a1)
    -- Line: 37
    -- upvalues: UGCValidationService (val), u27 (ref)
    -- types: a1: userdata
    local v1, v2 = UGCValidationService:ValidatePropertiesSensible(a1, u27[a1.ClassName])

    if not v1 then
        return false,
            {
                (string.format("%s %s has invalid properties: %s. These properties may be numeric values with NaNs or Infs, or strings/BinaryStrings longer than the max number of characters.", a1.ClassName, a1:GetFullName(), table.concat(v2, ", "))),
            }
    end

    return true
end

function v1.validate(a1, a2)
    -- Line: 58
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), u27 (ref)
    -- upvalues: getFIntUGCValidateMaxHSRDataLen (val), FailureReasonsAccumulator (val), validateIndividual (val)
    -- upvalues: Analytics (val)
    -- types: a1: userdata
    if not getEngineFeatureEngineUGCValidatePropertiesSensible() then
        return true
    end

    local v1 = tick()

    if not u27 then
        u27 = {HiddenSurfaceRemovalAsset = {HSRData = getFIntUGCValidateMaxHSRDataLen()}}
    end

    local v2 = FailureReasonsAccumulator.new()
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    for i, j in Descendants do
        v2:updateReasons((validateIndividual(j)))
    end

    if not v2:getFinalResults() then
        Analytics.reportFailure(Analytics.ErrorType.validatePropertiesSensible_IncorrectPropertiesFound, nil, a2)
    end

    Analytics.recordScriptTime(script.Name, v1, a2)

    return v2:getFinalResults()
end

return v1