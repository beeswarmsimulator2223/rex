-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.HrdPropertiesSensible.HrdPropertiesSensible
-- Decompile time: 12.48 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local ValidationRulesUtil = require(Parent.util.ValidationRulesUtil)
local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local R15plusUtils = require(Parent.util.R15plusUtils)
local Vector3Utils = require(Parent.util.Vector3Utils)
local valueToString = require(Parent.util.valueToString)
local CFrameUtils = require(Parent.util.CFrameUtils)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    fflag = R15plusUtils.checkFlagEnabledForAllowHrd,
}
local u56 = game:DefineFastInt("UGCValidationHrdJointSizeHundredthsLimit", 150) / 100
local v2 = game:DefineFastInt("UGCValidationHrdJointRangeMinXHundredths", 0)
local v3 = game:DefineFastInt("UGCValidationHrdJointRangeMaxXHundredths", 0)
local v4 = game:DefineFastInt("UGCValidationHrdJointRangeMinYHundredths", 0)
local v5 = game:DefineFastInt("UGCValidationHrdJointRangeMaxYHundredths", 0)
local v6 = game:DefineFastInt("UGCValidationHrdJointRangeMinZHundredths", 0)
local v7 = game:DefineFastInt("UGCValidationHrdJointRangeMaxZHundredths", 0)
local v8 = game:DefineFastInt("UGCValidationHrdOriginOffsetMinYHundredths", -500)
local v9 = game:DefineFastInt("UGCValidationHrdOriginOffsetMaxYHundredths", 500)
local u109 = Vector3.new(v2 / 100, v4 / 100, v6 / 100)
local u114 = Vector3.new(v3 / 100, v5 / 100, v7 / 100)
local u119 = Vector3.new(0, v8 / 100, 0)
local u124 = Vector3.new(0, v9 / 100, 0)
local u131 = game:DefineFastInt("UGCValidationDrdJointSizeHundredthsLimit", 150) / 100
local v10 = game:DefineFastInt("UGCValidationDrdJointRangeMinXHundredths", 0)
local v11 = game:DefineFastInt("UGCValidationDrdJointRangeMaxXHundredths", 0)
local v12 = game:DefineFastInt("UGCValidationDrdJointRangeMinYHundredths", 0)
local v13 = game:DefineFastInt("UGCValidationDrdJointRangeMaxYHundredths", 0)
local v14 = game:DefineFastInt("UGCValidationDrdJointRangeMinZHundredths", 0)
local v15 = game:DefineFastInt("UGCValidationDrdJointRangeMaxZHundredths", 0)
local u172 = Vector3.new(v10 / 100, v12 / 100, v14 / 100)
local u177 = Vector3.new(v11 / 100, v13 / 100, v15 / 100)

local function checkVectorRange(a1, a2, a3, a4, a5, a6)
    -- Line: 45
    -- upvalues: Vector3Utils (val), ErrorSourceStrings (val), valueToString (val)
    -- types: a2: string, a3: string, a4: vector, a5: vector, a6: vector
    if not Vector3Utils.isInRange(a4, a5, a6) then
        a1:fail(
            ErrorSourceStrings.Keys.HrdProperties_PropertyOutOfRange,
            {
                jointName = a2,
                propertyName = a3,
                currentValue = valueToString(a4),
                valueMin = valueToString(a5),
                valueMax = valueToString(a6),
            }
        )
    end
end

local function checkSize(a1, a2, a3, a4, a5)
    -- Line: 64
    -- upvalues: ErrorSourceStrings (val), valueToString (val)
    -- types: a2: string, a3: string, a4: number, a5: number
    if a4 < 0 or a5 < a4 then
        a1:fail(
            ErrorSourceStrings.Keys.HrdProperties_PropertyOutOfRange,
            {
                valueMin = "0",
                jointName = a2,
                propertyName = a3,
                currentValue = valueToString(a4),
                valueMax = valueToString(a5),
            }
        )
    end
end

function v1.run(a1, a2)
    -- Line: 82
    -- upvalues: getAllInstancesIsA (val), ValidationRulesUtil (val), CFrameUtils (val), Vector3Utils (val), u119 (val)
    -- upvalues: u124 (val), ErrorSourceStrings (val), valueToString (val), R15plusUtils (val), checkSize (val)
    -- upvalues: u56 (val), checkVectorRange (val), u109 (val), u114 (val), u131 (val), u172 (val), u177 (val)
    local ContainedJointLabels, DigitsRigDescription, HumanoidRigDescription, Joint, JointRangeMax, JointRangeMin,
        JointSize, OriginOffset, v1, v2, v3
    local v4 = a1

    for i, j in getAllInstancesIsA(a2.rootInstance, "MeshPart") do
        HumanoidRigDescription = j:FindFirstChildWhichIsA("HumanoidRigDescription")
        v3 = ValidationRulesUtil.rigAttachmentToParentMap[j.Name]

        if HumanoidRigDescription ~= nil then
            v4:setReportingInstance(HumanoidRigDescription)

            OriginOffset = HumanoidRigDescription.OriginOffset

            if j.Name ~= "LowerTorso" then
                if not CFrameUtils.fuzzyEq(OriginOffset, CFrame.identity) then
                    v4:fail(
                        ErrorSourceStrings.Keys.HrdProperties_UncontainedJoint,
                        {jointName = "originOffset", foundMeshName = j.Name}
                    )
                end
            elseif not CFrameUtils.fuzzyEq(OriginOffset.Rotation, CFrame.identity)
                or not Vector3Utils.isInRange(OriginOffset.Position, u119, u124) then
                v4:fail(
                    ErrorSourceStrings.Keys.HrdProperties_OriginOutsideBounds,
                    {valueMin = valueToString(u119), valueMax = valueToString(u124)}
                )
            end

            ContainedJointLabels = HumanoidRigDescription:GetContainedJointLabels(j.Name)

            for k, n in R15plusUtils.getHrdJointLabels() do
                v2 = ("%*RigAttachment"):format(n.Name) == v3
                Joint = HumanoidRigDescription:GetJoint(n)

                if v2 then
                    if not Joint or Joint.Name ~= v3 or Joint.ClassName ~= "Attachment" then
                        v4:fail(
                            ErrorSourceStrings.Keys.HrdMissingStandardJoint,
                            {jointName = n.Name}
                        )
                    end
                end

                if Joint then
                    if table.find(ContainedJointLabels, n) then
                        if not v2 then
                            if Joint.Name ~= n.Name or Joint.ClassName ~= "Bone" then
                                v4:fail(
                                    ErrorSourceStrings.Keys.HrdImproperJointMapping,
                                    {jointName = n.Name, boneName = n.Name}
                                )
                            end
                        end

                        JointSize = HumanoidRigDescription:GetJointSize(n)
                        JointRangeMin = HumanoidRigDescription:GetJointRangeMin(n)
                        JointRangeMax = HumanoidRigDescription:GetJointRangeMax(n)

                        checkSize(v4, n.Name, "size", JointSize, u56)
                        checkVectorRange(v4, n.Name, "rangeMin", JointRangeMin, u109, u114)
                        checkVectorRange(v4, n.Name, "rangeMax", JointRangeMax, u109, u114)

                        if not Vector3Utils.isFirstLessOrEqual(JointRangeMin, JointRangeMax) then
                            v4:fail(
                                ErrorSourceStrings.Keys.HrdProperties_MinAboveMax,
                                {jointName = n.Name}
                            )
                        end
                    else
                        v4:fail(
                            ErrorSourceStrings.Keys.HrdProperties_UncontainedJoint,
                            {jointName = n.Name, foundMeshName = j.Name}
                        )
                    end
                end
            end

            DigitsRigDescription = j:FindFirstChildWhichIsA("DigitsRigDescription")

            if DigitsRigDescription ~= nil then
                v4:setReportingInstance(DigitsRigDescription)

                if j.Name ~= "LeftHand"
                    or DigitsRigDescription.Side ~= Enum.DigitsRigDescriptionSide.Left then
                    if j.Name ~= "RightHand"
                        or DigitsRigDescription.Side ~= Enum.DigitsRigDescriptionSide.Right then
                        v1 = "None"

                        if j.Name == "LeftHand" then
                            v1 = "Left"
                        elseif j.Name == "RightHand" then
                            v1 = "Right"
                        end

                        v4:fail(
                            ErrorSourceStrings.Keys.HrdCheck_DrdInvalidSide,
                            {
                                partName = j.Name,
                                expectedSide = v1,
                                foundSide = DigitsRigDescription.Side.Name,
                            }
                        )
                    end
                end

                checkSize(v4, "Index", "size", DigitsRigDescription.IndexSize, u131)
                checkSize(v4, "Thumb", "size", DigitsRigDescription.ThumbSize, u131)
                checkSize(v4, "Middle", "size", DigitsRigDescription.MiddleSize, u131)
                checkSize(v4, "Pinky", "size", DigitsRigDescription.PinkySize, u131)
                checkSize(v4, "Ring", "size", DigitsRigDescription.RingSize, u131)
                checkVectorRange(v4, "Index", "range", DigitsRigDescription.IndexRange, u172, u177)
                checkVectorRange(v4, "Thumb", "range", DigitsRigDescription.ThumbRange, u172, u177)
                checkVectorRange(v4, "Pinky", "range", DigitsRigDescription.PinkyRange, u172, u177)
                checkVectorRange(v4, "Ring", "range", DigitsRigDescription.RingRange, u172, u177)
                checkVectorRange(v4, "Middle", "range", DigitsRigDescription.MiddleRange, u172, u177)
            end
        end
    end
end

return v1