-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateMakeupAsset
-- Decompile time: 0.99 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local validateTags = require(Parent.validation.validateTags)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local validateDependencies = require(Parent.validation.validateDependencies)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local getFFlagUGCValidateMakeupCategoryParity = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)

return function(a1)
    -- Line: 12
    -- upvalues: getFFlagUGCValidateMakeupCategoryParity (val), validateSingleInstance (val), validateDependencies (val)
    -- upvalues: FailureReasonsAccumulator (val), validateTags (val)
    local v1, v2
    local instances = a1.instances

    if not getFFlagUGCValidateMakeupCategoryParity() then
        v1, v2 = validateSingleInstance(instances, a1)

        if not v1 then
            return false, v2
        end
    end

    v1 = instances[1]
    local v3, v4 = validateDependencies(
        v1,
        a1,
        {skipExistenceCheck = true, skipOwnershipCheck = true}
    )

    if not v3 then
        return false, v4
    end

    v2 = FailureReasonsAccumulator.new()

    if not getFFlagUGCValidateMakeupCategoryParity() then
        v2:updateReasons((validateTags(v1, a1)))
    end

    return v2:getFinalResults()
end