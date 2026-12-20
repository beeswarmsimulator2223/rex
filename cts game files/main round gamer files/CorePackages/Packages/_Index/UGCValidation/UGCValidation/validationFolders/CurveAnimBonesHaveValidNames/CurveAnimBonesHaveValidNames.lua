-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBonesHaveValidNames.CurveAnimBonesHaveValidNames
-- Decompile time: 2.17 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    conditionalData = {ValidationEnums.SharedDataMember.curveAnimBoneData},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2)
        -- Line: 20
        -- upvalues: CurveAnimationHierarchyUtils (val), CurveAnimBoneHierarchyUtils (val), ErrorSourceStrings (val)
        local CurveAnim_InvalidBoneName, v1, v2, v3, v4
        local v5 = nil
        local v6 = nil

        for i, j in a2.curveAnimations, v5, v6 do
            for k, n in j:GetDescendants() do
                if n:IsA("Folder") then
                    v1 = CurveAnimationHierarchyUtils.folderHasAnimationTracks(n)
                    v2 = CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(n.Name)
                    v3 = CurveAnimBoneHierarchyUtils.isBoneFolderName(n.Name)

                    if v1 and not v2 and not v3 then
                        CurveAnim_InvalidBoneName = ErrorSourceStrings.Keys.CurveAnim_InvalidBoneName
                        v4 = {boneName = n.Name}

                        v7:fail(CurveAnim_InvalidBoneName, v4)
                    end
                end
            end
        end
    end,
}