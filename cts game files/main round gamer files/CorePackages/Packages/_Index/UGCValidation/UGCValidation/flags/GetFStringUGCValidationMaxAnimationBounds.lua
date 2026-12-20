-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidationMaxAnimationBounds
-- Decompile time: 0.72 ms

game:DefineFastString("UGCValidationMaxAnimationBounds", "25")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidationMaxAnimationBounds")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6