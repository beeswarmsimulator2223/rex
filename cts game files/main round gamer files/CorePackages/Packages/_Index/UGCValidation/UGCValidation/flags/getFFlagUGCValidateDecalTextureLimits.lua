-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.getFFlagUGCValidateDecalTextureLimits
-- Decompile time: 0.54 ms

local Parent_2 = script.Parent.Parent
local getEngineUGCValidateAssetTextureLimits = require(Parent_2.flags.getEngineUGCValidateAssetTextureLimits)

game:DefineFastFlag("UGCValidateDecalTextureLimits", false)

return function() -- Line: 7; upvalues: getEngineUGCValidateAssetTextureLimits (val)
    return getEngineUGCValidateAssetTextureLimits() and game:GetFastFlag("UGCValidateDecalTextureLimits")
end