-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimHierarchyCorrect.CurveAnimHierarchyCorrect
-- Decompile time: 2.72 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local getFFlagUGCValidateMaxTotalInstances = require(Parent.flags.getFFlagUGCValidateMaxTotalInstances)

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
        -- upvalues: getFFlagUGCValidateMaxTotalInstances (val), ErrorSourceStrings (val)
        -- upvalues: CurveAnimationHierarchyUtils (val)
        local v1, v2
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a2.curveAnimations, v3, v4 do
            v1 = #j:GetDescendants()

            if getFFlagUGCValidateMaxTotalInstances() < v1 then
                v5:fail(
                    ErrorSourceStrings.Keys.CurveAnim_TooManyDescendants,
                    {
                        count = tostring(v1),
                        maxAllowed = tostring((getFFlagUGCValidateMaxTotalInstances())),
                    }
                )
                return
            end

            v2 = 0

            for k, n in j:GetChildren() do
                if n:IsA("Folder") and CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(n.Name) then
                    v2 = v2 + 1

                    if v2 > 1 then
                        v5:fail(ErrorSourceStrings.Keys.CurveAnim_MultipleBodyRoots)
                        return
                    end
                end
            end

            if v2 == 0 then
                v5:fail(ErrorSourceStrings.Keys.CurveAnim_NoBodyRoot)
                return
            end

            for m, i5 in j:GetChildren() do
                if not i5:IsA("MarkerCurve") and not i5:IsA("AnimationRigData") then
                    if i5:IsA("Folder") then
                        continue
                    end

                    v5:fail(
                        ErrorSourceStrings.Keys.CurveAnim_UnexpectedChild,
                        {childName = i5.Name}
                    )

                    return
                end

                if #i5:GetChildren() > 0 then
                    v5:fail(ErrorSourceStrings.Keys.CurveAnim_ChildrenOnMarkerOrRig)
                    return
                end
            end
        end
    end,
}