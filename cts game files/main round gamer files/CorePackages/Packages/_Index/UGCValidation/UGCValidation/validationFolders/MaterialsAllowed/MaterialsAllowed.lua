-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.MaterialsAllowed.MaterialsAllowed
-- Decompile time: 1.62 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
}

local function buildAcceptedMaterialList() -- Line: 22; upvalues: Constants (val)
    local v1 = {}

    for k in pairs(Constants.MATERIAL_WHITELIST) do
        table.insert(v1, k.Name)
    end

    return table.concat(v1, ", ")
end

function v1.run(a1, a2)
    -- Line: 30
    -- upvalues: Constants (val), buildAcceptedMaterialList (val), ErrorSourceStrings (val)
    local rootInstance = a2.rootInstance
    local Descendants = rootInstance:GetDescendants()

    table.insert(Descendants, rootInstance)

    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, j in Descendants, v2, v3 do
        if j:IsA("BasePart") and not Constants.MATERIAL_WHITELIST[j.Material] then
            v1 = v1 or buildAcceptedMaterialList()
            a1:fail(
                ErrorSourceStrings.Keys.MaterialNotAllowed,
                {InstanceNameList = j:GetFullName(), AllowedMaterials = v1}
            )
        end
    end
end

return v1