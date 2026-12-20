-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBonesHaveValidParents.CurveAnimBonesHaveValidParents
-- Decompile time: 3.60 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local R15plusUtils = require(Parent.util.R15plusUtils)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    conditionalData = {ValidationEnums.SharedDataMember.curveAnimBoneData},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}
local u40 = {"Head", "UpperTorso", "LeftFoot", "RightFoot", "LeftHand", "RightHand"}
local u47 = nil

local function getParentMap() -- Line: 24; upvalues: u47 (ref), u40 (val), R15plusUtils (val)
    local path, v1, v2, v3

    if u47 then
        return u47
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in u40, v5, v6 do
        v3 = R15plusUtils.getSchemaFlatHierarchyList(
            R15plusUtils.getAvatarBoneSchema(j),
            {j}
        )

        for k, n in v3 do
            if n.ClassName == "Bone" then
                path = n.path
                v1 = path[#path - 1]
                v2 = v3[v1]

                if v2 and v2.ClassName == "Bone" then
                    v4[k] = v1
                end
            end
        end
    end

    u47 = v4

    return v4
end

function v1.run(a1, a2)
    -- Line: 52
    -- upvalues: getParentMap (val), CurveAnimBoneHierarchyUtils (val), ErrorSourceStrings (val)
    local CurveAnim_BoneRequiresParent, v1, v2
    local v3 = getParentMap()
    local v4 = nil
    local v5 = nil

    for i, j in a2.curveAnimations, v4, v5 do
        v2 = {}

        for k, n in j:GetDescendants() do
            if n:IsA("Folder") and CurveAnimBoneHierarchyUtils.isBoneFolderName(n.Name) then
                v2[n.Name] = true
            end
        end

        for m in v2 do
            v1 = v3[m]

            if v1 ~= nil and not v2[v1] then
                CurveAnim_BoneRequiresParent = ErrorSourceStrings.Keys.CurveAnim_BoneRequiresParent
                v6:fail(
                    CurveAnim_BoneRequiresParent,
                    {boneName = m, parentBoneName = v1}
                )
            end
        end
    end
end

return v1