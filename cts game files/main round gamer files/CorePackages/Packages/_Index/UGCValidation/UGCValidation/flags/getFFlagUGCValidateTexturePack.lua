-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.getFFlagUGCValidateTexturePack
-- Decompile time: 0.50 ms

local Parent_2 = script.Parent.Parent
local getEngineUGCValidateTexturePackCPlusPlus = require(Parent_2.flags.getEngineUGCValidateTexturePackCPlusPlus)

game:DefineFastFlag("UGCValidateTexturePack", false)

return function() -- Line: 7; upvalues: getEngineUGCValidateTexturePackCPlusPlus (val)
    return game:GetFastFlag("UGCValidateTexturePack") and getEngineUGCValidateTexturePackCPlusPlus()
end