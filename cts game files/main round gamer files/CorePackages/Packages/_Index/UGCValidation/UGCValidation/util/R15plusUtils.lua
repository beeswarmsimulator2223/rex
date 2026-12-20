-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.R15plusUtils
-- Decompile time: 7.65 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local u10 = {}
local u11 = nil
local flags = Parent.flags
local getFFlagUGCValidationAllowHRDUpload = require(flags.getFFlagUGCValidationAllowHRDUpload)
local getFFlagDebugAllowHRDUploadOnBundleBackend = require(flags.getFFlagDebugAllowHRDUploadOnBundleBackend)
local u19 = {"Index", "Middle", "Pinky", "Ring", "Thumb"}

local function buildDrdSchema(a1) -- Line: 14; upvalues: u19 (val); types: a1: string
    local v1, v2, v3, v4, v5
    local v6 = {}

    for i, j in u19 do
        v3 = ("%*Hand%*"):format(a1, j)
        v4 = ("%*1"):format(v3)
        v5 = ("%*2"):format(v3)
        v1 = {ClassName = "Bone"}
        v2 = {}
        v2[v5] = {ClassName = "Bone", _children = {[(("%*3"):format(v3))] = {ClassName = "Bone"}}}
        v1._children = v2
        v6[v4] = v1
    end

    return v6
end

local u26 = {
    HeadBase = {
        ClassName = "Bone",
        _children = {
            FaceCenterAttachment = {ClassName = "Attachment"},
            FaceFrontAttachment = {ClassName = "Attachment"},
            HairAttachment = {ClassName = "Attachment"},
            HatAttachment = {ClassName = "Attachment"},
        },
    },
}
local u33 = {
    Spine = {
        ClassName = "Bone",
        _children = {
            Chest = {
                ClassName = "Bone",
                _children = {
                    BodyBackAttachment = {ClassName = "Attachment"},
                    BodyFrontAttachment = {ClassName = "Attachment"},
                    NeckRigAttachment = {ClassName = "Attachment"},
                    NeckAttachment = {ClassName = "Attachment"},
                    LeftClavicle = {
                        ClassName = "Bone",
                        _children = {
                            LeftCollarAttachment = {ClassName = "Attachment"},
                            LeftShoulderRigAttachment = {ClassName = "Attachment"},
                        },
                    },
                    RightClavicle = {
                        ClassName = "Bone",
                        _children = {
                            RightCollarAttachment = {ClassName = "Attachment"},
                            RightShoulderRigAttachment = {ClassName = "Attachment"},
                        },
                    },
                },
            },
        },
    },
}
local u50 = {LeftToeBase = {ClassName = "Bone"}}
local u52 = {RightToeBase = {ClassName = "Bone"}}
local Left = buildDrdSchema("Left")
local Right = buildDrdSchema("Right")
u10.JointRotationName = "JointRotation"
local u61 = false

function u10.setIsBackendBundleUpload(a1) -- Line: 126; upvalues: u61 (ref); types: a1: boolean
    u61 = a1
end

function u10.checkFlagEnabledForAllowHrd()
    -- Line: 130
    -- upvalues: getFFlagUGCValidationAllowHRDUpload (val), getFFlagDebugAllowHRDUploadOnBundleBackend (val), u61 (ref)
    if getFFlagUGCValidationAllowHRDUpload() then
        return true
    end

    if getFFlagDebugAllowHRDUploadOnBundleBackend() and u61 then
        return true
    end

    return false
end

local u64 = nil
local u65 = nil

function u10.getHrdJointLabels() -- Line: 148; upvalues: u64 (ref)
    if u64 == nil then
        u64 = Instance.new("HumanoidRigDescription"):GetJointLabels()
    end

    return u64
end

function u10.getDrdJointLabels() -- Line: 155; upvalues: u65 (ref)
    if u65 == nil then
        u65 = Instance.new("DigitsRigDescription"):GetJointLabels()
    end

    return u65
end

function u10.getJointNameWhitelist() -- Line: 162; upvalues: u11 (ref), Constants (val), u10 (val)
    if u11 ~= nil then
        return u11
    end

    u11 = {}

    for i, j in Constants.R15_STANDARD_JOINT_NAMES do
        u11[i] = true
    end

    for k, n in u10.getHrdJointLabels() do
        u11[n.Name] = true
    end

    for m, i5 in u10.getDrdJointLabels() do
        u11[(("LeftHand%*"):format(i5.Name))] = true
        u11[(("RightHand%*"):format(i5.Name))] = true
    end

    return u11
end

function u10.getNameWhitelistOfClassInSchema(a1, a2) -- Line: 184; upvalues: u10 (val); types: a2: string
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1, v2, v3 do
        if j.ClassName == v4 then
            v1[i] = true
        end

        if j._children ~= nil then
            for k, n in u10.getNameWhitelistOfClassInSchema(j._children, v4) do
                v1[k] = n
            end
        end
    end

    return v1
end

function u10.getSchemaFlatHierarchyList(a1, a2) -- Line: 204; upvalues: u10 (val); types: a2: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = table.clone(a2)
        table.insert(v1, i)

        v2 = {ClassName = j.ClassName, path = v1}
        v3[i] = v2

        if j._children ~= nil then
            for k, n in u10.getSchemaFlatHierarchyList(j._children, v1) do
                v3[k] = n
            end
        end
    end

    return v3
end

function u10.getFingerFlatSuffixes() -- Line: 228; upvalues: u19 (val)
    return u19
end

function u10.getDrdSchema(a1) -- Line: 232; upvalues: Left (val), Right (val); types: a1: string
    if a1 == "Left" then
        return Left
    end

    if a1 == "Right" then
        return Right
    end

    error("Invalid side: " .. a1)
end

function u10.getAvatarBoneSchema(a1)
    -- Line: 242
    -- upvalues: u26 (val), u33 (val), u50 (val), u52 (val), Left (val), Right (val)
    -- types: a1: string
    if a1 == "Head" then
        return u26
    end

    if a1 == "UpperTorso" then
        return u33
    end

    if a1 == "LeftFoot" then
        return u50
    end

    if a1 == "RightFoot" then
        return u52
    end

    if a1 == "LeftHand" then
        return Left
    end

    if a1 == "RightHand" then
        return Right
    end

    return {}
end

return u10