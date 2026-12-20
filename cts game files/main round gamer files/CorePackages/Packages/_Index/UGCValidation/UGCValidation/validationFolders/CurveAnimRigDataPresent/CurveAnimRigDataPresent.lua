-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimRigDataPresent.CurveAnimRigDataPresent
-- Decompile time: 2.68 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)
local getEngineFeatureIsValidR15Plus = require(Parent.flags.getEngineFeatureIsValidR15Plus)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2)
        -- Line: 20
        -- upvalues: ErrorSourceStrings (val), CurveAnimBoneHierarchyUtils (val), getEngineFeatureIsValidR15Plus (val)
        local CurveAnim_InvalidRigData, CurveAnim_InvalidRigDataR15Plus, CurveAnim_MultipleRigData,
            CurveAnim_NoRigData, v1
        local v2 = nil
        local v3 = nil

        for i, j in a2.curveAnimations, v2, v3 do
            v1 = 0

            for k, n in j:GetChildren() do
                if n:IsA("AnimationRigData") then
                    v1 = v1 + 1

                    if v1 > 1 then
                        CurveAnim_MultipleRigData = ErrorSourceStrings.Keys.CurveAnim_MultipleRigData
                        v4:fail(CurveAnim_MultipleRigData)

                        return
                    end
                end
            end

            if v1 == 0 then
                CurveAnim_NoRigData = ErrorSourceStrings.Keys.CurveAnim_NoRigData
                v4:fail(CurveAnim_NoRigData)

                return
            end

            if not CurveAnimBoneHierarchyUtils.hasBoneFolders(j) then
                for m, i5 in j:GetChildren() do
                    if i5:IsA("AnimationRigData") and not i5:IsValidR15() then
                        CurveAnim_InvalidRigData = ErrorSourceStrings.Keys.CurveAnim_InvalidRigData
                        v4:fail(CurveAnim_InvalidRigData)

                        return
                    end
                end
            elseif getEngineFeatureIsValidR15Plus() then
                for i6, i7 in j:GetChildren() do
                    if i7:IsA("AnimationRigData") and not i7:IsValidR15Plus() then
                        CurveAnim_InvalidRigDataR15Plus = ErrorSourceStrings.Keys.CurveAnim_InvalidRigDataR15Plus
                        v4:fail(CurveAnim_InvalidRigDataR15Plus)

                        return
                    end
                end
            end
        end
    end,
}