-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateCanLoad
-- Decompile time: 0.83 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

return function(a1, a2) -- Line: 9; upvalues: UGCValidationService (val), Analytics (val); types: a1: string
    local success, err = pcall(function() -- Line: 10; upvalues: UGCValidationService (upval), a1 (val)
        return UGCValidationService:CanLoadAsset(a1)
    end)

    if success and err then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateCanLoad, nil, a2)

    return false, {"Asset could not be loaded"}
end