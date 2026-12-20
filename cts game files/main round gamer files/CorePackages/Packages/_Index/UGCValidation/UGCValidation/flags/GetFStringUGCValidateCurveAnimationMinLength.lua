-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidateCurveAnimationMinLength
-- Decompile time: 1.07 ms

game:DefineFastString("UGCValidateCurveAnimationMinLength", "0")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidateCurveAnimationMinLength")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6