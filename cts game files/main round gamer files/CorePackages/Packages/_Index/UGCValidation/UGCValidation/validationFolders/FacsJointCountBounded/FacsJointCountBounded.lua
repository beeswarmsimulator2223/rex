-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.FacsJointCountBounded.FacsJointCountBounded
-- Decompile time: 1.86 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateFacsJointCountBounded = require(Parent.flags.getFFlagUGCValidateFacsJointCountBounded)
local getFIntUGCValidateFacsJointCountMaximum = require(Parent.flags.getFIntUGCValidateFacsJointCountMaximum)

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    fflag = getFFlagUGCValidateFacsJointCountBounded,
    expectedFailures = {"Asset_EF_DynamicHeadExcessiveFacs"},
    run = function(a1, a2) -- Line: 23; upvalues: getFIntUGCValidateFacsJointCountMaximum (val), ErrorSourceStrings (val)
        local v1 = #a2.renderMeshesData.Head.editable:GetBones()
        local v2 = getFIntUGCValidateFacsJointCountMaximum()

        if v2 < v1 then
            a1:fail(
                ErrorSourceStrings.Keys.FacsJointCountBounded,
                {
                    maxFacsJointCount = string.format("%d", v2),
                    actualJointCount = string.format("%d", v1),
                }
            )
        end
    end,
}