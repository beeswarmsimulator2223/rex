-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.HSRAssetStructureValid.HSRAssetStructureValid
-- Decompile time: 1.20 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 20; upvalues: ValidationEnums (val), ErrorSourceStrings (val)
        if a2.consumerConfig.consumerEnv ~= ValidationEnums.ConsumerEnv.IEC
            and a2.consumerConfig.source ~= "AutoSetup" then
            local rootInstance = a2.rootInstance
            local Descendants = rootInstance:GetDescendants()

            table.insert(Descendants, rootInstance)

            for i, j in Descendants do
                if j:IsA("BaseWrap") and not j:IsHSRReady() then
                    a1:fail(
                        ErrorSourceStrings.Keys.HSRDataNotReady,
                        {InstancePath = j:GetFullName()}
                    )
                end
            end
        end
    end,
}