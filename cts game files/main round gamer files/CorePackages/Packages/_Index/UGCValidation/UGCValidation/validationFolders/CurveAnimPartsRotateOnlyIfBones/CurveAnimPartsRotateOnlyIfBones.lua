-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimPartsRotateOnlyIfBones.CurveAnimPartsRotateOnlyIfBones
-- Decompile time: 4.85 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)
local CurveAnimTranslationUtils = require(Parent.util.CurveAnimTranslationUtils)
local u33 = game:DefineFastInt("UGCValidateBodyPartTranslationMaxDistanceHundredths", 100)
local u39 = game:DefineFastInt("UGCValidateLowerTorsoTranslationMaxDistanceHundredths", 200)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    conditionalData = {},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2)
        -- Line: 26
        -- upvalues: ValidationEnums (val), u33 (val), u39 (val), CurveAnimBoneHierarchyUtils (val)
        -- upvalues: CurveAnimationHierarchyUtils (val), CurveAnimTranslationUtils (val), ErrorSourceStrings (val)
        local v1, v2, v3, v4
        local v5 = a2.uploadCategory == ValidationEnums.UploadCategory.ANIMATION
        local v6 = u33 / 100
        local v7 = u39 / 100
        local v8 = nil
        local v9 = nil
        local v10 = a1

        for i, j in a2.curveAnimations, v8, v9 do
            if v5 then
                for k, n in j:GetDescendants() do
                    if n:IsA("Folder")
                        and CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(n.Name) then
                        v2 = if n.Name ~= "LowerTorso" then v6 else v7
                        v3, v4 = CurveAnimTranslationUtils.translationExceedsThreshold(n, v2)

                        if v3 then
                            v10:fail(
                                ErrorSourceStrings.Keys.CurveAnim_BodyPartTranslationExceedsThreshold,
                                {
                                    bodyPartName = n.Name,
                                    distance = string.format("%.3f", v4),
                                    maxDistance = string.format("%.3f", v2),
                                }
                            )
                        end
                    end
                end
            else
                v1 = false

                for m, i5 in j:GetDescendants() do
                    if i5:IsA("Folder") and CurveAnimBoneHierarchyUtils.isBoneFolderName(i5.Name) then
                        v1 = true
                        break
                    end
                end

                if v1 then
                    for i6, i7 in j:GetDescendants() do
                        if i7:IsA("Folder")
                            and CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(i7.Name) then
                            v2 = if i7.Name ~= "LowerTorso" then v6 else v7
                            v3, v4 = CurveAnimTranslationUtils.translationExceedsThreshold(i7, v2)

                            if v3 then
                                v10:fail(
                                    ErrorSourceStrings.Keys.CurveAnim_BodyPartTranslationExceedsThreshold,
                                    {
                                        bodyPartName = i7.Name,
                                        distance = string.format("%.3f", v4),
                                        maxDistance = string.format("%.3f", v2),
                                    }
                                )
                            end
                        end
                    end
                end
            end
        end
    end,
}