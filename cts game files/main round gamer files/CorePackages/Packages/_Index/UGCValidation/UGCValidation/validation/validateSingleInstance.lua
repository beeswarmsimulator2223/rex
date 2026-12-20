-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateSingleInstance
-- Decompile time: 1.36 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

return function(a1, a2) -- Line: 7; upvalues: Analytics (val); types: a1: table
    local assetTypeEnum = a2.assetTypeEnum

    if #a1 == 0 then
        Analytics.reportFailure(Analytics.ErrorType.validateSingleInstance_ZeroInstances, nil, a2)
        return false,
            {
                string.format("Failed to find an instance of the asset type '%s'. Make sure one exists and try again.", assetTypeEnum.Name),
            }
    end

    if not (#a1 > 1) then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateSingleInstance_MultipleInstances, nil, a2)

    return false,
        {
            string.format("Selected more than one instance of type '%s'. Please, select a single instance of this type and try again.", assetTypeEnum.Name),
        }
end