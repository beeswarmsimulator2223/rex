-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.InstanceTreeMatchesSchema.InstanceTreeMatchesSchema
-- Decompile time: 2.41 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.MAKEUP,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 22; upvalues: Constants (val), ErrorSourceStrings (val)
        local InstanceTreeBannedClass, InstanceTreeBannedName_2, v1, v2
        local rootInstance = a2.rootInstance

        if Constants.BANNED_NAMES[rootInstance.Name] then
            a1:fail(
                ErrorSourceStrings.Keys.InstanceTreeBannedName,
                {InstancePath = rootInstance:GetFullName()}
            )
        end

        for i, j in rootInstance:GetDescendants() do
            for k, n in Constants.BANNED_CLASS_NAMES do
                if j:IsA(n) then
                    InstanceTreeBannedClass = ErrorSourceStrings.Keys.InstanceTreeBannedClass
                    v2 = {InstancePath = j:GetFullName(), ClassName = n}

                    v3:fail(InstanceTreeBannedClass, v2)
                end
            end

            if Constants.BANNED_NAMES[j.Name] then
                InstanceTreeBannedName_2 = ErrorSourceStrings.Keys.InstanceTreeBannedName
                v1 = {InstancePath = j:GetFullName()}

                v3:fail(InstanceTreeBannedName_2, v1)
            end
        end
    end,
}