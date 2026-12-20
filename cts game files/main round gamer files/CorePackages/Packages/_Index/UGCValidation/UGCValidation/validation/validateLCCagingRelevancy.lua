-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLCCagingRelevancy
-- Decompile time: 1.79 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)
local getFIntUGCLCCagingRelevancyMinimum = require(Parent.flags.getFIntUGCLCCagingRelevancyMinimum)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 11
    -- upvalues: pcallDeferred (val), UGCValidationService (val), Analytics (val)
    -- upvalues: getFIntUGCLCCagingRelevancyMinimum (val)
    -- types: a4: vector, a5: vector
    local v1, v2, v3 = pcallDeferred(
        function()
            -- Line: 19
            -- upvalues: UGCValidationService (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
            return UGCValidationService:GetEditableCagingRelevancyMetrics(a1.editableMesh, a2.editableMesh, a3.editableMesh, a4, a5)
        end,
        a6
    )

    if not v1 then
        Analytics.reportFailure(Analytics.ErrorType.validateCagingRelevancy_FailedToExecute, nil, a6)
        return false,
            {
                string.format("Failed to execute cage relevancy detection for '%s'. Make sure the cage mesh exists and try again.", a3.fullName),
            }
    end

    if v3 == 0 then
        return true
    end

    local v4 = math.floor(100 * v2 / v3)

    if not (v4 < getFIntUGCLCCagingRelevancyMinimum()) then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateCagingRelevancy_IrrelevantCaging, nil, a6)

    return false,
        {
            string.format("Validation detected %d%% of the outer cage edits do not cover the accessory. Make sure you are moving the outer cage only where needed.[Read more](https://create.roblox.com/docs/art/validation-errors#cageRelevancy)", 100 - v4),
        }
end