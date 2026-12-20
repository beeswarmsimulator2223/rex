-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ContentNotEditable.ContentNotEditable
-- Decompile time: 1.44 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateBackendContentNotEditable = require(Parent.flags.getFFlagUGCValidateBackendContentNotEditable)

return {
    categories = Constants.AllAssetUploadCategoriesIncludingMakeup,
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.consumerConfig,
    },
    fflag = getFFlagUGCValidateBackendContentNotEditable,
    expectedFailures = {},
    run = function(a1, a2) -- Line: 20; upvalues: ValidationEnums (val), Constants (val), ErrorSourceStrings (val)
        local v1

        if a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC then
            return
        end

        local Descendants = a2.rootInstance:GetDescendants()
        table.insert(Descendants, a2.rootInstance)

        local v2 = nil
        local v3 = nil

        for i, j in Descendants, v2, v3 do
            v1 = Constants.CONTENT_TYPED_PROPERTIES_BY_CLASS[j.ClassName]

            if v1 then
                for k, n in v1 do
                    if j[n].Object ~= nil then
                        a1:fail(
                            ErrorSourceStrings.Keys.ContentNotEditable,
                            {InstanceFullName = j:GetFullName(), FieldName = n}
                        )
                    end
                end
            end
        end
    end,
}