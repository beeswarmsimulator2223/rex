-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateScaleType
-- Decompile time: 0.56 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local Analytics = require(Parent.Analytics)

return function(a1, a2) -- Line: 12; upvalues: Constants (val), Analytics (val); types: a1: userdata?
    if not a1 or Constants.AvatarPartScaleTypes[a1.Value] then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateScaleType_InvalidAvatarPartScaleType, nil, a2)
    assert(a1.Parent)

    return false,
        {
            string.format("The AvatarPartScaleType value in '%s' is invalid. Please, verify the value you are using is either Classic, ProportionsSlender, or ProportionsNormal.", a1.Parent.Name),
        }
end