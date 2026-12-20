-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimLoopingRequired.CurveAnimLoopingRequired
-- Decompile time: 1.07 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.ANIMATION},
    requiredData = {
        ValidationEnums.SharedDataMember.curveAnimations,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2) -- Line: 17; upvalues: ErrorSourceStrings (val)
        if a2.uploadEnum.assetType == Enum.AssetType.JumpAnimation then
            return
        end

        for i, j in a2.curveAnimations do
            if not j.Loop then
                a1:fail(
                    ErrorSourceStrings.Keys.CurveAnim_LoopingNotEnabled,
                    {animationName = j:GetFullName()}
                )
            end
        end
    end,
}