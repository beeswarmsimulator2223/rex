-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.getFFlagUGCValidateCheckTexturePackOwner
-- Decompile time: 0.43 ms

local Parent_2 = script.Parent.Parent
local getEngineUGCValidateTexturePackCPlusPlus = require(Parent_2.flags.getEngineUGCValidateTexturePackCPlusPlus)

game:DefineFastFlag("UGCValidateCheckTexturePackOwner", false)

return function() -- Line: 7; upvalues: getEngineUGCValidateTexturePackCPlusPlus (val)
    return game:GetFastFlag("UGCValidateCheckTexturePackOwner") and getEngineUGCValidateTexturePackCPlusPlus()
end