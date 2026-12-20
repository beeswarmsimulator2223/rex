-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidateFrameDeltaKeyTimeTol
-- Decompile time: 0.58 ms

game:DefineFastString("UGCValidateFrameDeltaKeyTimeTol", "0.85")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidateFrameDeltaKeyTimeTol")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6