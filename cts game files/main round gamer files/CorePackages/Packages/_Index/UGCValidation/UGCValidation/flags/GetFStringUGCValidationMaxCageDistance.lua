-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidationMaxCageDistance
-- Decompile time: 0.58 ms

game:DefineFastString("UGCValidationMaxCageDistance", "0.3")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidationMaxCageDistance")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6