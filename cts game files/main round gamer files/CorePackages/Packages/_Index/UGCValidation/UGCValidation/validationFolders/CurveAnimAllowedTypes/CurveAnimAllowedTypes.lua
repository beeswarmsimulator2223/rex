-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimAllowedTypes.CurveAnimAllowedTypes
-- Decompile time: 2.31 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAddObjectValueToAcceptableTypes = require(Parent.flags.getFFlagUGCValidateAddObjectValueToAcceptableTypes)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}
local u33 = {"MarkerCurve", "AnimationRigData", "Folder", "Vector3Curve", "EulerRotationCurve", "FloatCurve"}

if getFFlagUGCValidateAddObjectValueToAcceptableTypes() then
    table.insert(u33, "ObjectValue")
end

function v1.run(a1, a2) -- Line: 33; upvalues: u33 (val), ErrorSourceStrings (val)
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in a2.curveAnimations, v2, v3 do
        for k, n in j:GetDescendants() do
            v1 = false

            for m, i5 in u33 do
                if n:IsA(i5) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.CurveAnim_InvalidInstanceTypes,
                    {allowedTypes = table.concat(u33, ", ")}
                )
                return
            end
        end
    end
end

return v1