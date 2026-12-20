-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.ValidateEmoteAnimation
-- Decompile time: 2.88 ms

local Parent = script.Parent.Parent
local util = Parent.util

require(util.Types)

local createEmoteSchema = require(util.createEmoteSchema)
local FailureReasonsAccumulator = require(util.FailureReasonsAccumulator)
local validation = Parent.validation
local validateSingleInstance = require(validation.validateSingleInstance)
local validateInstanceTree = require(validation.validateInstanceTree)
local validateTags = require(validation.validateTags)
local validateDependencies = require(validation.validateDependencies)
local ValidatePropertiesSensible = require(validation.ValidatePropertiesSensible)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local u33 = {}

function u33.validateStructure(a1)
    -- Line: 24
    -- upvalues: validateSingleInstance (val), validateInstanceTree (val), createEmoteSchema (val)
    local v1, v2 = validateSingleInstance(
        a1.instances or {},
        a1
    )

    if not v1 then
        return false, v2
    end

    v2 = a1.instances[1]
    local v3, v4 = validateInstanceTree(createEmoteSchema(), v2, a1)

    if not v3 then
        return false, v4
    end

    return true, nil, v2
end

function u33.validate(a1)
    -- Line: 45
    -- upvalues: u33 (val), getEngineFeatureEngineUGCValidatePropertiesSensible (val), ValidatePropertiesSensible (val)
    -- upvalues: validateDependencies (val), FailureReasonsAccumulator (val), validateTags (val)
    local v1, v2, v3 = u33.validateStructure(a1)

    if not v1 then
        return false, v2
    end

    local v4 = v3

    if getEngineFeatureEngineUGCValidatePropertiesSensible() then
        v1, v2 = ValidatePropertiesSensible.validate(v4, a1)

        if not v1 then
            return false, v2
        end
    end

    v2, v3 = validateDependencies(
        v4,
        a1,
        {skipExistenceCheck = true, skipOwnershipCheck = true}
    )

    if not v2 then
        return false, v3
    end

    v1 = FailureReasonsAccumulator.new()
    v1:updateReasons((validateTags(v4, a1)))

    return v1:getFinalResults()
end

return u33