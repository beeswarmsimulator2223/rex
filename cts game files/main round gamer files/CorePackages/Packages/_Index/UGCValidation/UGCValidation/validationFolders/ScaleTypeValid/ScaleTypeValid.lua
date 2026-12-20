-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ScaleTypeValid.ScaleTypeValid
-- Decompile time: 1.86 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 22; upvalues: Constants (val), ErrorSourceStrings (val)
        local Name, ScaleTypeInvalid, v1
        local rootInstance = a2.rootInstance
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        local v2 = nil
        local v3 = nil

        for i, j in Descendants, v2, v3 do
            if j:IsA("StringValue")
                and j.Name == "AvatarPartScaleType"
                and not Constants.AvatarPartScaleTypes[j.Value] then
                ScaleTypeInvalid = ErrorSourceStrings.Keys.ScaleTypeInvalid
                v1 = {}
                Name = if not j.Parent then j.Name else j.Parent.Name
                v1.ParentName = Name

                a1:fail(ScaleTypeInvalid, v1)
            end
        end
    end,
}