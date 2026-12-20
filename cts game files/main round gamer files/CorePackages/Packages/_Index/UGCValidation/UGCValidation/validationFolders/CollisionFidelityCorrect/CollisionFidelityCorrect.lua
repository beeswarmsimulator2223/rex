-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CollisionFidelityCorrect.CollisionFidelityCorrect
-- Decompile time: 1.21 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = game:DefineFastString("UGCValidationBodyPartCollisionFidelity", "Default")

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 21; upvalues: u21 (val), ErrorSourceStrings (val)
        local rootInstance = a2.rootInstance
        local Default = Enum.CollisionFidelity.Default

        pcall(function() -- Line: 29; upvalues: Default (ref), u21 (upval)
            Default = Enum.CollisionFidelity[u21]
        end)

        local Descendants = rootInstance:GetDescendants()
        table.insert(Descendants, 1, rootInstance)

        for i, j in Descendants do
            if j:IsA("MeshPart") and j.CollisionFidelity ~= Default then
                a1:fail(
                    ErrorSourceStrings.Keys.CollisionFidelityWrong,
                    {InstancePath = j:GetFullName(), ExpectedFidelity = Default.Name}
                )
            end
        end
    end,
}