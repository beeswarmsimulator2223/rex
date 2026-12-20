-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.JointRotationAttachmentsLimited.JointRotationAttachmentsLimited
-- Decompile time: 4.73 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getDiffBetweenOrientations = require(Parent.util.getDiffBetweenOrientations)
local valueToString = require(Parent.util.valueToString)
local getAllInstancesWithName = require(Parent.util.getAllInstancesWithName)
local R15plusUtils = require(Parent.util.R15plusUtils)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    fflag = R15plusUtils.checkFlagEnabledForAllowHrd,
}
local u47 = game:DefineFastInt("UGCValidationJointRotationMaximumHundredthPositionOffset", 1)
local u53 = game:DefineFastInt("UGCValidationJointRotationMaximumDegreeOrientationOffset", 1)
local u54 = {}
local Torso = Enum.AssetType.Torso
u54[Torso] = {
    RightShoulderRigAttachment = CFrame.fromOrientation(0, 0, 0),
    LeftShoulderRigAttachment = CFrame.fromOrientation(0, 3.141592653589793, 0),
}
local RightArm = Enum.AssetType.RightArm
u54[RightArm] = {RightShoulderRigAttachment = CFrame.fromOrientation(0, 0, -1.5707963267948966)}
local LeftArm = Enum.AssetType.LeftArm
u54[LeftArm] = {LeftShoulderRigAttachment = CFrame.fromOrientation(0, 3.141592653589793, -1.5707963267948966)}

function v1.run(a1, a2)
    -- Line: 36
    -- upvalues: getAllInstancesWithName (val), R15plusUtils (val), ErrorSourceStrings (val), u54 (val)
    -- upvalues: getDiffBetweenOrientations (val), u53 (val), valueToString (val), u47 (val)
    local CFrame_2, Magnitude, Name, Parent, v1, v2, v3
    local v4 = {LeftShoulderRigAttachment = 0, RightShoulderRigAttachment = 0}
    local v5, v6 = a1, a2

    for i, j in getAllInstancesWithName(a2.rootInstance, R15plusUtils.JointRotationName) do
        Parent = j.Parent
        v5:setReportingInstance(j)

        if j.ClassName ~= "Attachment" or not Parent:IsA("Attachment") then
            v5:fail(
                ErrorSourceStrings.Keys.JointRotAtt_WrongInstanceClass,
                {instPath = j:GetFullName()}
            )
        elseif v4[Parent.Name] == nil then
            v5:fail(
                ErrorSourceStrings.Keys.JointRotAtt_UnrecognizedParent,
                {parentPath = Parent:GetFullName()}
            )
        elseif v4[Parent.Name] ~= 1 then
            Name = Parent.Name
            v4[Name] = v4[Name] + 1

            if u54[v6.uploadEnum.assetType] ~= nil
                and u54[v6.uploadEnum.assetType][Parent.Name] ~= nil then
                v1 = u54[v6.uploadEnum.assetType][Parent.Name]
                CFrame_2 = j.CFrame
                v2 = getDiffBetweenOrientations(v1, CFrame_2)

                if u53 < v2 then
                    v2 = Vector3.new((v1:ToOrientation()))
                    v3 = Vector3.new(math.deg(v2.X), math.deg(v2.Y), (math.deg(v2.Z)))

                    v5:fail(
                        ErrorSourceStrings.Keys.JointRotAtt_Rotated,
                        {instPath = j:GetFullName(), expectedOrientation = valueToString(v3)}
                    )
                end

                Magnitude = (CFrame_2.Position - Vector3.new(0, 0, 0)).Magnitude

                if u47 / 100 < Magnitude then
                    v5:fail(
                        ErrorSourceStrings.Keys.JointRotAtt_Moved,
                        {
                            instPath = j:GetFullName(),
                            expectedPosition = valueToString((Vector3.new(0, 0, 0))),
                        }
                    )
                end
            end
        else
            v5:fail(
                ErrorSourceStrings.Keys.JointRotAtt_MultipleAttachments,
                {parentPath = Parent:GetFullName()}
            )
        end
    end
end

return v1