-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidateMaxAnimationMovement
-- Decompile time: 0.70 ms

game:DefineFastString("UGCValidateMaxAnimationMovement", "0.3")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidateMaxAnimationMovement")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6