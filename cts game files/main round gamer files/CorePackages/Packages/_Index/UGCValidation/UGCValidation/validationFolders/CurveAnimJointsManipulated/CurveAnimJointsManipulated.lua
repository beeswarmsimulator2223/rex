-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimJointsManipulated.CurveAnimJointsManipulated
-- Decompile time: 2.11 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2) -- Line: 18; upvalues: CurveAnimationHierarchyUtils (val), ErrorSourceStrings (val)
        local Descendants, Position, Rotation, v1, v2
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a2.curveAnimations, v3, v4 do
            v1 = CurveAnimationHierarchyUtils.getBodyPartFolderRoot(j)

            if not v1 then
                v5:fail(ErrorSourceStrings.Keys.CurveAnim_NoJointManipulation)
                return
            end

            Descendants = v1:GetDescendants()
            table.insert(Descendants, v1)

            v2 = false

            for k, n in Descendants do
                if n:IsA("Folder")
                    and CurveAnimationHierarchyUtils.getBodyPartToParentMap()[n.Name] then
                    Position = n:FindFirstChild("Position")
                    Rotation = n:FindFirstChild("Rotation")

                    if Position
                        and Position:IsA("Vector3Curve")
                        and Rotation
                        and Rotation:IsA("EulerRotationCurve") then
                        v2 = true
                        break
                    end
                end
            end

            if not v2 then
                v5:fail(ErrorSourceStrings.Keys.CurveAnim_NoJointManipulation)
                return
            end
        end
    end,
}