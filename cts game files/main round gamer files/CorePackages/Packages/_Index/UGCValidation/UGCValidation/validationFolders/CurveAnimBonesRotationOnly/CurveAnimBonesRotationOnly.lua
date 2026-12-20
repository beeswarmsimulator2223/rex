-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBonesRotationOnly.CurveAnimBonesRotationOnly
-- Decompile time: 2.88 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)
local CurveAnimTranslationUtils = require(Parent.util.CurveAnimTranslationUtils)
local u29 = game:DefineFastInt("UGCValidateBoneTranslationMaxDistanceHundredths", 100)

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
        -- Line: 23
        -- upvalues: u29 (val), CurveAnimBoneHierarchyUtils (val), CurveAnimTranslationUtils (val)
        -- upvalues: ErrorSourceStrings (val)
        local CurveAnim_BoneTranslationExceedsThreshold, v1, v2, v3
        local v4 = u29 / 100
        local v5 = nil
        local v6 = nil

        for i, j in a2.curveAnimations, v5, v6 do
            for k, n in j:GetDescendants() do
                if n:IsA("Folder") and CurveAnimBoneHierarchyUtils.isBoneFolderName(n.Name) then
                    v1, v2 = CurveAnimTranslationUtils.translationExceedsThreshold(n, v4)

                    if v1 then
                        CurveAnim_BoneTranslationExceedsThreshold = ErrorSourceStrings.Keys.CurveAnim_BoneTranslationExceedsThreshold
                        v3 = {
                            boneName = n.Name,
                            distance = string.format("%.3f", v2),
                            maxDistance = string.format("%.3f", v4),
                        }

                        v7:fail(CurveAnim_BoneTranslationExceedsThreshold, v3)
                    end
                end
            end
        end
    end,
}