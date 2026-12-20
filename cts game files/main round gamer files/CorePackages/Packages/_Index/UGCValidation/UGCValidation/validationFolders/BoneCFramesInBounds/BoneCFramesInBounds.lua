-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.BoneCFramesInBounds.BoneCFramesInBounds
-- Decompile time: 3.61 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local R15plusUtils = require(Parent.util.R15plusUtils)
local Vector3Utils = require(Parent.util.Vector3Utils)
local CFrameUtils = require(Parent.util.CFrameUtils)
local v1 = {}
local u38 = game:DefineFastInt("UGCValidationBoneCFrameBoundsMultiplierHundredths", 110)
v1.categories = {
    ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
    ValidationEnums.UploadCategory.DYNAMIC_HEAD,
}
v1.requiredData = {
    ValidationEnums.SharedDataMember.rootInstance,
    ValidationEnums.SharedDataMember.renderMeshesData,
}
v1.fflag = R15plusUtils.checkFlagEnabledForAllowHrd
local u56 = game:DefineFastInt("UGCValidationMinimumJointDistanceHundredths", 5) / 100

function v1.run(a1, a2)
    -- Line: 22
    -- upvalues: u38 (val), getAllInstancesIsA (val), Vector3Utils (val), ErrorSourceStrings (val), CFrameUtils (val)
    -- upvalues: u56 (val)
    local v1, v2, v3, v4, v5, v6
    local rootInstance = a2.rootInstance
    local v7 = u38 / 100
    local v8 = getAllInstancesIsA(rootInstance, "MeshPart")
    local v9 = nil
    local v10 = nil
    local v11, v12 = a2, a1

    for i, j in v8, v9, v10 do
        v6 = v11.renderMeshesData[j.Name]

        if v6 then
            v1 = v6.originalSize * v6.scale * v7 / 2
            v2 = j.CFrame:Inverse()
            v3 = getAllInstancesIsA(j, "Bone")
            v4 = nil
            v5 = nil

            for k, n in v3, v4, v5 do
                v12:setReportingInstance(n)

                if not Vector3Utils.isInRange((v2 * n.WorldCFrame).Position, -v1, v1) then
                    v12:fail(
                        ErrorSourceStrings.Keys.HrdBone_OutOfBounds,
                        {bonePath = n:GetFullName(), partName = j.Name}
                    )
                end

                if not CFrameUtils.fuzzyEq(n.Transform, CFrame.identity) then
                    v12:fail(
                        ErrorSourceStrings.Keys.HrdBone_TransformNotIdentity,
                        {bonePath = n:GetFullName()}
                    )
                end

                if n.Parent:IsA("Bone") and n.Position.Magnitude < u56 then
                    v12:fail(
                        ErrorSourceStrings.Keys.HrdBone_TooCloseToParent,
                        {bonePath = n:GetFullName()}
                    )
                end
            end
        end
    end
end

return v1