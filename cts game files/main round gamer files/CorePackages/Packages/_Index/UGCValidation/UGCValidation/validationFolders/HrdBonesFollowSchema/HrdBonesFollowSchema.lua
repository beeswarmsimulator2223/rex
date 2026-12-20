-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.HrdBonesFollowSchema.HrdBonesFollowSchema
-- Decompile time: 7.81 ms

local fillBoneTreeFlatList
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getEngineFeatureEngineUGCValidateInstanceTreesEquivalent = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local shouldValidateR15LegacyDuplicate = require(Parent.util.shouldValidateR15LegacyDuplicate)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
        ValidationEnums.SharedDataMember.consumerConfig,
    },
    fflag = R15plusUtils.checkFlagEnabledForAllowHrd,
}
local u51 = game:DefineFastFlag("UGCValidationRemoveHRDBlocker", false)

function fillBoneTreeFlatList(a1, a2, a3)
    -- Line: 23
    -- upvalues: fillBoneTreeFlatList (val)
    -- types: a1: userdata, a2: boolean, a3: table
    local v1

    for i, j in a1:GetChildren() do
        v1 = a2

        if j:IsA("Bone") then
            v1 = true
        end

        if v1 then
            table.insert(v2, j)
        end

        fillBoneTreeFlatList(j, v1, v2)
    end
end

local function nameIsMappedInRigDescriptions(a1, a2, a3)
    -- Line: 38
    -- upvalues: R15plusUtils (val)
    -- types: a1: userdata, a2: userdata, a3: userdata?
    local Joint_2

    for i, j in R15plusUtils.getHrdJointLabels() do
        if a1.Name == j.Name then
            Joint_2 = a2:GetJoint(j)
            return Joint_2 and Joint_2.UniqueId == a1.UniqueId
        end
    end

    if a3 then
        local Joint

        for k, n in R15plusUtils.getDrdJointLabels() do
            if a1.Name == (("%*Hand%*"):format(a3.Side.Name, n.Name)) then
                Joint = a3:GetJoint(n)
                return Joint and Joint.UniqueId == a1.UniqueId
            end
        end
    end

    return false
end

local function validateBonesForRoot(a1, a2)
    -- Line: 64
    -- upvalues: getAllInstancesIsA (val), u51 (val), ErrorSourceStrings (val), R15plusUtils (val)
    -- upvalues: fillBoneTreeFlatList (val), nameIsMappedInRigDescriptions (val)
    -- types: a1: userdata
    local DigitsRigDescription, HumanoidRigDescription, Name, Name_2, Name_3, path, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = a2

    for i, j in getAllInstancesIsA(a1, "MeshPart") do
        Name = j.Name
        HumanoidRigDescription = j:FindFirstChildWhichIsA("HumanoidRigDescription")
        DigitsRigDescription = j:FindFirstChildWhichIsA("DigitsRigDescription")

        if HumanoidRigDescription ~= nil and not u51 then
            v10:fail(ErrorSourceStrings.Keys.HrdCheck_TempR15BonesUploadNotAllowed, nil, HumanoidRigDescription)
        end

        if HumanoidRigDescription ~= nil then
            v1 = R15plusUtils.getSchemaFlatHierarchyList(
                R15plusUtils.getAvatarBoneSchema(Name),
                {Name}
            )
            v2 = {}

            fillBoneTreeFlatList(j, false, v2)

            v3 = {[Name] = true}
            v4 = nil
            v5 = nil

            for k, n in v2, v4, v5 do
                v10:setReportingInstance(n)

                Name_3 = n.Name
                v7 = v1[Name_3]

                if Name_3 ~= R15plusUtils.JointRotationName then
                    if v7 == nil or v7.ClassName ~= n.ClassName then
                        v10:fail(
                            ErrorSourceStrings.Keys.HrdCheck_UndefinedInstanceInBoneTree,
                            {instName = Name_3, className = n.ClassName}
                        )
                    elseif not v3[Name_3] then
                        v3[Name_3] = true

                        if v7.ClassName == "Bone"
                            and not nameIsMappedInRigDescriptions(n, HumanoidRigDescription, DigitsRigDescription) then
                            v10:fail(
                                ErrorSourceStrings.Keys.HrdCheck_BoneNotMappedInHRD,
                                {boneName = Name_3}
                            )
                        end
                    else
                        v10:fail(
                            ErrorSourceStrings.Keys.HrdCheck_DuplicateInstance,
                            {instName = Name_3}
                        )
                    end
                end
            end

            for m, i5 in j:GetDescendants() do
                v10:setReportingInstance(i5)

                v6 = v1[i5.Name]

                if v6 and i5:IsA("Attachment") and i5.Name ~= R15plusUtils.JointRotationName then
                    path = v6.path
                    v8 = #path - 1

                    if i5.ClassName == "Attachment" then
                        while v8 > 1 do
                            if v3[path[v8]] then
                                break
                            end

                            v8 = v8 - 1
                        end
                    end

                    v9 = v6.path[v8]
                    Name_2 = i5.Parent.Name

                    if Name_2 ~= v9 then
                        v10:fail(
                            ErrorSourceStrings.Keys.HrdCheck_ImproperParent,
                            {
                                instName = i5.Name,
                                parentName = Name_2,
                                expectedParentName = v9,
                            }
                        )
                    end
                end
            end
        else
            for i6, i7 in (getAllInstancesIsA(j, "Bone")) do
                v10:fail(
                    ErrorSourceStrings.Keys.HrdCheck_BoneWithoutHrd,
                    {bonePath = i7:GetFullName()},
                    i7
                )
            end

            if DigitsRigDescription ~= nil then
                v10:fail(ErrorSourceStrings.Keys.HrdCheck_DrdWithoutHrd, nil, DigitsRigDescription)
            end
        end
    end
end

function v1.run(a1, a2)
    -- Line: 159
    -- upvalues: validateBonesForRoot (val), getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val)
    -- upvalues: shouldValidateR15LegacyDuplicate (val), ErrorSourceStrings (val)
    validateBonesForRoot(a2.rootInstance, a1)

    if getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() and shouldValidateR15LegacyDuplicate(a2) then
        if a2.r15LegacyDuplicateRoot == nil then
            a1:fail(ErrorSourceStrings.Keys.FolderStructureMismatch)
            return
        end

        a1:setReportingRoot(a2.r15LegacyDuplicateRoot)
        validateBonesForRoot(a2.r15LegacyDuplicateRoot, a1)
        a1:setReportingRoot(a2.rootInstance)
    end
end

return v1