-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.TposeAdjustmentSensible.TposeAdjustmentSensible
-- Decompile time: 7.52 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local Vector3Utils = require(Parent.util.Vector3Utils)
local valueToString = require(Parent.util.valueToString)
local CFrameUtils = require(Parent.util.CFrameUtils)
local getDiffBetweenOrientations = require(Parent.util.getDiffBetweenOrientations)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.renderMeshesData,
    },
    fflag = require(Parent.flags.getEngineFeatureEngineUGCValidateTPoseAdjustment),
}
local UGCValidationService = game:GetService("UGCValidationService")
local v2 = game:DefineFastInt("UGCValidationTposeShoulderDegreeOffsetThreshold", 30)
local v3 = game:DefineFastInt("UGCValidationTposeElbowDegreeOffsetThreshold", 30)
local v4 = game:DefineFastInt("UGCValidationTposeWristDegreeOffsetThreshold", 30)
local v5 = game:DefineFastInt("UGCValidationTposeClavicleDegreeOffsetThreshold", 30)
local u85 = game:DefineFastInt("UGCValidationTposeFingerDegreeOffsetThreshold", 30)
local u91 = game:DefineFastInt("UGCValidationTposeGeneralDegreeOffsetThreshold", 30)
local u98 = game:DefineFastInt("UGCValidationTposePositionOffsetPercentThreshold", 40) / 100
local u99 = {
    [Enum.RigLabel.LeftShoulder] = v2,
    [Enum.RigLabel.RightShoulder] = v2,
    [Enum.RigLabel.LeftElbow] = v3,
    [Enum.RigLabel.RightElbow] = v3,
    [Enum.RigLabel.LeftWrist] = v4,
    [Enum.RigLabel.RightWrist] = v4,
    [Enum.RigLabel.LeftClavicle] = v5,
    [Enum.RigLabel.RightClavicle] = v5,
}

local function checkJointTposeAdjustment(a1, a2, a3, a4, a5, a6)
    -- Line: 42
    -- upvalues: UGCValidationService (val), getDiffBetweenOrientations (val), ErrorSourceStrings (val)
    -- upvalues: CFrameUtils (val), Vector3Utils (val), valueToString (val)
    -- types: a3: userdata, a4: userdata, a5: vector, a6: number
    local ExpectedTposeRotation = UGCValidationService:GetExpectedTposeRotation(a2, a4)

    if a6 < getDiffBetweenOrientations(a3.Rotation, ExpectedTposeRotation) then
        a1:fail(
            ErrorSourceStrings.Keys.HrdTposeRotation,
            {
                jointName = a2.Name,
                degLimit = a6,
                expectedOrientation = CFrameUtils.getRotationString(ExpectedTposeRotation),
            }
        )
    end

    if not Vector3Utils.isInRange(a3.Position, a5 * -1, a5) then
        a1:fail(
            ErrorSourceStrings.Keys.HrdTposePosition,
            {jointName = a2.Name, offsetLimit = valueToString(a5)}
        )
    end
end

function v1.run(a1, a2)
    -- Line: 69
    -- upvalues: getAllInstancesIsA (val), u98 (val), checkJointTposeAdjustment (val), u99 (val), u91 (val), u85 (val)
    local DigitsRigDescription, HumanoidRigDescription, TposeAdjustment, TposeAdjustment_2, v1, v2, v3, v4, v5, v6, v7
    local rootInstance = a2.rootInstance
    local v8, v9 = a1, a2

    for i, j in getAllInstancesIsA(rootInstance, "MeshPart") do
        HumanoidRigDescription = j:FindFirstChildWhichIsA("HumanoidRigDescription")

        if HumanoidRigDescription ~= nil then
            v8:setReportingInstance(j)

            v7 = v9.renderMeshesData[j.Name]
            v1 = v7.originalSize * v7.scale * u98
            v2 = HumanoidRigDescription:GetContainedJointLabels(j.Name)
            v3 = nil
            v4 = nil

            for k, n in v2, v3, v4 do
                if HumanoidRigDescription:GetJoint(n) then
                    TposeAdjustment_2 = HumanoidRigDescription:GetTposeAdjustment(n)
                    v5 = u99[n] or u91

                    checkJointTposeAdjustment(v8, n, TposeAdjustment_2, rootInstance, v1, v5)
                end
            end

            DigitsRigDescription = j:FindFirstChildWhichIsA("DigitsRigDescription")

            if DigitsRigDescription ~= nil then
                for m, i5 in DigitsRigDescription:GetJointLabels() do
                    if DigitsRigDescription:GetJoint(i5) then
                        TposeAdjustment = DigitsRigDescription:GetTposeAdjustment(i5)
                        v6 = u99[i5] or u85

                        checkJointTposeAdjustment(v8, i5, TposeAdjustment, rootInstance, v1, v6)
                    end
                end
            end
        end
    end
end

return v1