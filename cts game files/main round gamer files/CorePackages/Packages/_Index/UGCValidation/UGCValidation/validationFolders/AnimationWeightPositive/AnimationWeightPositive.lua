-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AnimationWeightPositive.AnimationWeightPositive
-- Decompile time: 1.30 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.ANIMATION},
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.ExpectedRootSchema},
    run = function(a1, a2) -- Line: 17; upvalues: ErrorSourceStrings (val)
        local Value

        if a2.uploadEnum.assetType ~= Enum.AssetType.IdleAnimation then
            return
        end

        for i, j in a2.rootInstance:GetDescendants() do
            if j:IsA("NumberValue") and j.Name == "Weight" then
                Value = j.Value

                if Value <= 0 then
                    a1:fail(
                        ErrorSourceStrings.Keys.Animation_WeightNotPositive,
                        {
                            animationName = if not j.Parent then "Unknown" else j.Parent:GetFullName(),
                            weight = tostring(Value),
                        }
                    )
                end
            end
        end
    end,
}