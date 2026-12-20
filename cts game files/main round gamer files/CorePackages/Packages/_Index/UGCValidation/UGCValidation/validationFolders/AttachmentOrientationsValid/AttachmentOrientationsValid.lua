-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AttachmentOrientationsValid.AttachmentOrientationsValid
-- Decompile time: 7.80 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getDiffBetweenOrientations = require(Parent.util.getDiffBetweenOrientations)
local floatEquals = require(Parent.util.floatEquals)
local valueToString = require(Parent.util.valueToString)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local AttachmentRotationFInts = require(Parent.util.AttachmentRotationFInts)
local u45 = game:DefineFastFlag("UGCValidateRigAttachmentRotationUsesDiff", false)
local thresholdGetters = AttachmentRotationFInts.thresholdGetters
local u56 = (CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, -1))))
    * CFrame.fromEulerAnglesXYZ(-1.5707963267948966, 0, 0)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
}

local function expectedGripAttCFrameRotation(a1, a2)
    -- Line: 36
    -- upvalues: R15plusUtils (val), getAttachmentCFrameInPartSpace (val), u56 (val)
    -- types: a1: userdata
    local v1
    local v2 = a1:FindFirstChild((if a2 ~= Enum.AssetType.RightArm then "Left" else "Right") .. "LowerArm")
    local v3 = a1:FindFirstChild(v1 .. "Hand")

    if v2 and v3 then
        local v4 = v2:FindFirstChild(v1 .. "ElbowRigAttachment", (R15plusUtils.checkFlagEnabledForAllowHrd()))
        local v5 = v2:FindFirstChild(v1 .. "WristRigAttachment", (R15plusUtils.checkFlagEnabledForAllowHrd()))
        local v6 = v3:FindFirstChild(v1 .. "WristRigAttachment", (R15plusUtils.checkFlagEnabledForAllowHrd()))
        local v7 = v3:FindFirstChild(v1 .. "GripAttachment", (R15plusUtils.checkFlagEnabledForAllowHrd()))

        if v4 and v5 and v6 and v7 then
            local v8 = getAttachmentCFrameInPartSpace(v6)
            local v9 = v8.Position
                - (v8 * (getAttachmentCFrameInPartSpace(v5):Inverse()) * (getAttachmentCFrameInPartSpace(v4))).Position

            return (CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966 - math.acos((Vector3.new(v9.X, math.max(0, -v9.Y), 0)).Unit.X)))
                * u56.Rotation
        end

        return CFrame.identity
    end

    return CFrame.identity
end

function v1.run(a1, a2)
    -- Line: 76
    -- upvalues: u45 (val), getDiffBetweenOrientations (val), getAttachmentCFrameInPartSpace (val)
    -- upvalues: thresholdGetters (val), floatEquals (val), ErrorSourceStrings (val)
    -- upvalues: expectedGripAttCFrameRotation (val), valueToString (val)
    local v1, v2, v3, v4, v5, v6
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local v7 = rootInstance:GetDescendants()
    local v8 = nil
    local v9 = nil
    local v10 = a1

    for i, j in v7, v8, v9 do
        if j.ClassName == "Attachment" then
            v6 = string.sub(j.Name, -13) == "RigAttachment"
            v1 = string.sub(j.Name, -14) == "GripAttachment"

            if v6 then
                if not u45 then
                    v3, v4, v5 = getAttachmentCFrameInPartSpace(j):ToOrientation()
                    v2 = not floatEquals(v3, 0)
                        or not floatEquals(v4, 0) or not floatEquals(v5, 0)
                else
                    v3 = getDiffBetweenOrientations(CFrame.identity, getAttachmentCFrameInPartSpace(j))
                    v2 = thresholdGetters.RigAttachment() < v3
                end

                if v2 then
                    v10:fail(
                        ErrorSourceStrings.Keys.AttachmentOrientationRigRotated,
                        {InstancePath = j:GetFullName()}
                    )
                end
            elseif thresholdGetters[j.Name] ~= nil then
                v2 = CFrame.new()

                if v1 and assetType then
                    if assetType == Enum.AssetType.RightArm
                        or assetType == Enum.AssetType.LeftArm then
                        v2 = expectedGripAttCFrameRotation(rootInstance, assetType)
                    end
                end

                v3 = getDiffBetweenOrientations(v2, getAttachmentCFrameInPartSpace(j))

                if thresholdGetters[j.Name]() < v3 then
                    v3 = Vector3.new((v2:ToOrientation()))
                    v4 = Vector3.new(math.deg(v3.X), math.deg(v3.Y), (math.deg(v3.Z)))

                    v10:fail(
                        ErrorSourceStrings.Keys.AttachmentOrientationDeviation,
                        {
                            InstancePath = j:GetFullName(),
                            ExpectedOrientation = valueToString(v4),
                            MaxDeviation = tostring((thresholdGetters[j.Name]())),
                        }
                    )
                end
            end
        end
    end
end

return v1