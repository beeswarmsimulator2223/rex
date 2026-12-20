-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ExpectedRootSchema.ExpectedRootSchema
-- Decompile time: 2.67 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local Constants = require(Parent.Constants)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local CreateExpectedSchema = require(Parent.util.CreateExpectedSchema)
local validateInstanceTreeAgainstSchema = require(Parent.util.validateInstanceTreeAgainstSchema)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getEngineFeatureEngineUGCValidateInstanceTreesEquivalent = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local shouldValidateR15LegacyDuplicate = require(Parent.util.shouldValidateR15LegacyDuplicate)

return {
    categories = Constants.AllUploadCategories,
    requiredData = {
        ValidationEnums.SharedDataMember.entrypointInput,
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadCategory,
        ValidationEnums.SharedDataMember.uploadEnum,
        ValidationEnums.SharedDataMember.consumerConfig,
    },
    run = function(a1, a2)
        -- Line: 23
        -- upvalues: ErrorSourceStrings (val), CreateExpectedSchema (val), validateInstanceTreeAgainstSchema (val)
        -- upvalues: getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val)
        -- upvalues: shouldValidateR15LegacyDuplicate (val)
        local rootInstance = a2.rootInstance
        local uploadCategory = a2.uploadCategory
        local uploadEnum = a2.uploadEnum

        if rootInstance == nil then
            a1:fail(ErrorSourceStrings.Keys.SelectionCountNotOne)
            return
        end

        validateInstanceTreeAgainstSchema(rootInstance, if not uploadEnum.bundleType then CreateExpectedSchema.generateAssetSchema(uploadCategory, uploadEnum.assetType, rootInstance) else if uploadEnum.bundleType ~= Enum.BundleType.Animations then CreateExpectedSchema.generateBundleSchema(a2.entrypointInput) else CreateExpectedSchema.generateAnimationPackBundleSchema(), a1)

        if getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() and shouldValidateR15LegacyDuplicate(a2) then
            local v1

            if a2.r15LegacyDuplicateRoot == nil then
                a1:fail(ErrorSourceStrings.Keys.FolderStructureMismatch)
                return
            end

            a1:setReportingRoot(a2.r15LegacyDuplicateRoot)
            validateInstanceTreeAgainstSchema(a2.r15LegacyDuplicateRoot, v1, a1)
            a1:setReportingRoot(rootInstance)
        end
    end,
}