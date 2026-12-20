-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidationMaxAnimationLength
-- Decompile time: 0.48 ms

game:DefineFastString("UGCValidationMaxAnimationLength", "10")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidationMaxAnimationLength")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6