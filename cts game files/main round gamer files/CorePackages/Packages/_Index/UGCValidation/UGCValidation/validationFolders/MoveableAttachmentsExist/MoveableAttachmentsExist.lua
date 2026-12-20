-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.MoveableAttachmentsExist.MoveableAttachmentsExist
-- Decompile time: 2.25 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local getAllInstancesWithName = require(Parent.util.getAllInstancesWithName)
local R15plusUtils = require(Parent.util.R15plusUtils)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    fflag = R15plusUtils.checkFlagEnabledForAllowHrd,
    run = function(a1, a2)
        -- Line: 16
        -- upvalues: getAllInstancesIsA (val), R15plusUtils (val), getAllInstancesWithName (val)
        -- upvalues: ErrorSourceStrings (val)
        local v1, v2, v3, v4
        local v5 = a1

        for i, j in getAllInstancesIsA(a2.rootInstance, "MeshPart") do
            v5:setReportingInstance(j)

            v1 = R15plusUtils.getNameWhitelistOfClassInSchema(R15plusUtils.getAvatarBoneSchema(j.Name), "Attachment")
            v2 = nil
            v3 = nil

            for k, n in v1, v2, v3 do
                if n then
                    v4 = getAllInstancesWithName(j, k)

                    if #v4 ~= 1 or v4[1].ClassName ~= "Attachment" then
                        v5:fail(
                            ErrorSourceStrings.Keys.MissingRequiredAttachment,
                            {attName = k, partName = j.Name}
                        )
                    end
                end
            end
        end
    end,
}