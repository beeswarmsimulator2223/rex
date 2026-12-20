-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.GetFStringUGCValidateMaxAnimationMovementPerPart
-- Decompile time: 2.57 ms

local Parent_2 = script.Parent.Parent
local GetFStringUGCValidateMaxAnimationMovement = require(Parent_2.flags.GetFStringUGCValidateMaxAnimationMovement)

local function getFallbackValue() -- Line: 25; upvalues: GetFStringUGCValidateMaxAnimationMovement (val)
    return GetFStringUGCValidateMaxAnimationMovement.asString()
end

game:DefineFastString("UGCValidateMaxAnimationMovementHead", "")
game:DefineFastString("UGCValidateMaxAnimationMovementUpperTorso", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftUpperLeg", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftLowerLeg", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftHand", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightUpperArm", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightLowerArm", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightHand", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftUpperArm", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftLowerArm", "")
game:DefineFastString("UGCValidateMaxAnimationMovementLeftFoot", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightUpperLeg", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightLowerLeg", "")
game:DefineFastString("UGCValidateMaxAnimationMovementRightFoot", "")

local u92 = {}
local u93 = {}

function u93.Head() -- Line: 47
    return game:GetFastString("UGCValidateMaxAnimationMovementHead")
end

function u93.UpperTorso() -- Line: 50
    return game:GetFastString("UGCValidateMaxAnimationMovementUpperTorso")
end

function u93.LeftUpperLeg() -- Line: 53
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftUpperLeg")
end

function u93.LeftLowerLeg() -- Line: 56
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftLowerLeg")
end

function u93.LeftHand() -- Line: 59
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftHand")
end

function u93.RightUpperArm() -- Line: 62
    return game:GetFastString("UGCValidateMaxAnimationMovementRightUpperArm")
end

function u93.RightLowerArm() -- Line: 65
    return game:GetFastString("UGCValidateMaxAnimationMovementRightLowerArm")
end

function u93.RightHand() -- Line: 68
    return game:GetFastString("UGCValidateMaxAnimationMovementRightHand")
end

function u93.LeftUpperArm() -- Line: 71
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftUpperArm")
end

function u93.LeftLowerArm() -- Line: 74
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftLowerArm")
end

function u93.LeftFoot() -- Line: 77
    return game:GetFastString("UGCValidateMaxAnimationMovementLeftFoot")
end

function u93.RightUpperLeg() -- Line: 80
    return game:GetFastString("UGCValidateMaxAnimationMovementRightUpperLeg")
end

function u93.RightLowerLeg() -- Line: 83
    return game:GetFastString("UGCValidateMaxAnimationMovementRightLowerLeg")
end

function u93.RightFoot() -- Line: 86
    return game:GetFastString("UGCValidateMaxAnimationMovementRightFoot")
end

function u92.asString(a1) -- Line: 91; upvalues: u93 (val), getFallbackValue (val); types: a1: string
    local v1 = u93[a1]

    if not v1 then
        return getFallbackValue()
    end

    local v2 = v1()

    if #v2 == 0 then
        return getFallbackValue()
    end

    return v2
end

function u92.asNumber(a1) -- Line: 103; upvalues: u92 (val); types: a1: string
    return (tonumber((u92.asString(a1))))
end

return u92