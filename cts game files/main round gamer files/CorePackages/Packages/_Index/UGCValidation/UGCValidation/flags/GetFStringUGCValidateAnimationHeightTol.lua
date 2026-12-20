-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidateAnimationHeightTol
-- Decompile time: 0.48 ms

game:DefineFastString("UGCValidateAnimationHeightTol", "-3.1")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidateAnimationHeightTol")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6