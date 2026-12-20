-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimJointRotationLimited.GetFStringUGCValidateMaxJointRotation
-- Decompile time: 0.44 ms

game:DefineFastString("UGCValidateMaxJointRotation", "180")

local u6 = {}

function u6.asString() -- Line: 9
    return game:GetFastString("UGCValidateMaxJointRotation")
end

function u6.asNumber() -- Line: 13; upvalues: u6 (val)
    return (tonumber((u6.asString())))
end

return u6