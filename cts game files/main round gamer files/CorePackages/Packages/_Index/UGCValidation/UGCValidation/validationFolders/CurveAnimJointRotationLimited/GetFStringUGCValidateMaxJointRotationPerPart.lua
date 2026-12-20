-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimJointRotationLimited.GetFStringUGCValidateMaxJointRotationPerPart
-- Decompile time: 2.91 ms

local GetFStringUGCValidateMaxJointRotation = require(script.Parent.GetFStringUGCValidateMaxJointRotation)

local function getFallbackValue() -- Line: 23; upvalues: GetFStringUGCValidateMaxJointRotation (val)
    return GetFStringUGCValidateMaxJointRotation.asString()
end

game:DefineFastString("UGCValidateMaxJointRotationHead", "")
game:DefineFastString("UGCValidateMaxJointRotationUpperTorso", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftUpperLeg", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftLowerLeg", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftHand", "")
game:DefineFastString("UGCValidateMaxJointRotationRightUpperArm", "")
game:DefineFastString("UGCValidateMaxJointRotationRightLowerArm", "")
game:DefineFastString("UGCValidateMaxJointRotationRightHand", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftUpperArm", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftLowerArm", "")
game:DefineFastString("UGCValidateMaxJointRotationLeftFoot", "")
game:DefineFastString("UGCValidateMaxJointRotationRightUpperLeg", "")
game:DefineFastString("UGCValidateMaxJointRotationRightLowerLeg", "")
game:DefineFastString("UGCValidateMaxJointRotationRightFoot", "")

local u90 = {}
local u91 = {}

function u91.Head() -- Line: 45
    return game:GetFastString("UGCValidateMaxJointRotationHead")
end

function u91.UpperTorso() -- Line: 48
    return game:GetFastString("UGCValidateMaxJointRotationUpperTorso")
end

function u91.LeftUpperLeg() -- Line: 51
    return game:GetFastString("UGCValidateMaxJointRotationLeftUpperLeg")
end

function u91.LeftLowerLeg() -- Line: 54
    return game:GetFastString("UGCValidateMaxJointRotationLeftLowerLeg")
end

function u91.LeftHand() -- Line: 57
    return game:GetFastString("UGCValidateMaxJointRotationLeftHand")
end

function u91.RightUpperArm() -- Line: 60
    return game:GetFastString("UGCValidateMaxJointRotationRightUpperArm")
end

function u91.RightLowerArm() -- Line: 63
    return game:GetFastString("UGCValidateMaxJointRotationRightLowerArm")
end

function u91.RightHand() -- Line: 66
    return game:GetFastString("UGCValidateMaxJointRotationRightHand")
end

function u91.LeftUpperArm() -- Line: 69
    return game:GetFastString("UGCValidateMaxJointRotationLeftUpperArm")
end

function u91.LeftLowerArm() -- Line: 72
    return game:GetFastString("UGCValidateMaxJointRotationLeftLowerArm")
end

function u91.LeftFoot() -- Line: 75
    return game:GetFastString("UGCValidateMaxJointRotationLeftFoot")
end

function u91.RightUpperLeg() -- Line: 78
    return game:GetFastString("UGCValidateMaxJointRotationRightUpperLeg")
end

function u91.RightLowerLeg() -- Line: 81
    return game:GetFastString("UGCValidateMaxJointRotationRightLowerLeg")
end

function u91.RightFoot() -- Line: 84
    return game:GetFastString("UGCValidateMaxJointRotationRightFoot")
end

function u90.asString(a1) -- Line: 89; upvalues: u91 (val), getFallbackValue (val); types: a1: string
    local v1 = u91[a1]

    if not v1 then
        return getFallbackValue()
    end

    local v2 = v1()

    if #v2 == 0 then
        return getFallbackValue()
    end

    return v2
end

function u90.asNumber(a1) -- Line: 101; upvalues: u90 (val); types: a1: string
    return (tonumber((u90.asString(a1))))
end

return u90