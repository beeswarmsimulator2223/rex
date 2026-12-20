-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidationMaxAnimationDeltas
-- Decompile time: 0.38 ms

game:DefineFastString("UGCValidationMaxAnimationDeltas", "1.5")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidationMaxAnimationDeltas")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6