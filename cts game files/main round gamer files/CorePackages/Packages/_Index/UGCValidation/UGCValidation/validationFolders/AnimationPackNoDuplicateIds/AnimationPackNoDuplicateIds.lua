-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AnimationPackNoDuplicateIds.AnimationPackNoDuplicateIds
-- Decompile time: 2.54 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.ANIMATION_PACK},
    requiredData = {ValidationEnums.SharedDataMember.contentIds},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.ExpectedRootSchema},
    run = function(a1, a2) -- Line: 16; upvalues: ErrorSourceStrings (val)
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in a2.contentIds, v2, v3 do
            if #j > 1 then
                v1 = {}

                for k, n in j do
                    table.insert(v1, (n.instance:GetFullName()))
                end

                a1:fail(
                    ErrorSourceStrings.Keys.AnimationPack_DuplicateAnimationId,
                    {animationId = i, instancePaths = table.concat(v1, ", ")}
                )
            end
        end
    end,
}