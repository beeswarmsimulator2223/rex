-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.PropertiesSensible.PropertiesSensible
-- Decompile time: 5.27 ms

local v1
local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local getFIntUGCValidateMaxHSRDataLen = require(Parent.flags.getFIntUGCValidateMaxHSRDataLen)
local getFFlagUGCValidateWrapDataCaps = require(Parent.flags.getFFlagUGCValidateWrapDataCaps)
local getFIntUGCValidateMaxHSRMeshIdDataLen = require(Parent.flags.getFIntUGCValidateMaxHSRMeshIdDataLen)
local getFFlagUGCValidateDisallowAeroMeshData = require(Parent.flags.getFFlagUGCValidateDisallowAeroMeshData)
local getFFlagUGCValidateTemporaryIdsBackendOnly = require(Parent.flags.getFFlagUGCValidateTemporaryIdsBackendOnly)
local describeProblematicProperties = require(script.Parent.describeProblematicProperties)
local u53 = {
    ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
    ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    ValidationEnums.UploadCategory.LAYERED_CLOTHING,
    ValidationEnums.UploadCategory.EYEBROW_EYELASH,
}
local v2 = {}
local AllAssetUploadCategories = if not require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)() then
    Constants.AllAssetUploadCategoriesIncludingMakeup
else
    Constants.AllAssetUploadCategories
v2.categories = AllAssetUploadCategories
v2.requiredData = {
    ValidationEnums.SharedDataMember.rootInstance,
    ValidationEnums.SharedDataMember.hsrAssets,
    ValidationEnums.SharedDataMember.consumerConfig,
    ValidationEnums.SharedDataMember.uploadCategory,
}
v2.expectedFailures = {}

local function walkInstanceTree(a1, a2, a3)
    -- Line: 41
    -- upvalues: UGCValidationService (val), ErrorSourceStrings (val), describeProblematicProperties (val)
    -- types: a2: userdata, a3: table
    local v1, v2, v3
    local Descendants = a2:GetDescendants()

    table.insert(Descendants, a2)

    for i, j in Descendants do
        v3 = a3[j.ClassName]
        v1, v2 = UGCValidationService:ValidatePropertiesSensible(j, v3)

        if not v1 then
            a1:fail(
                ErrorSourceStrings.Keys.PropertiesNotSensible,
                {
                    ClassName = j.ClassName,
                    InstancePath = j:GetFullName(),
                    ProblematicProperties = describeProblematicProperties(v2, v3),
                }
            )
        end
    end
end

function v2.run(a1, a2)
    -- Line: 66
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), getFIntUGCValidateMaxHSRDataLen (val)
    -- upvalues: getFFlagUGCValidateDisallowAeroMeshData (val), getFFlagUGCValidateWrapDataCaps (val)
    -- upvalues: ValidationEnums (val), getFFlagUGCValidateTemporaryIdsBackendOnly (val), u53 (val)
    -- upvalues: getFIntUGCValidateMaxHSRMeshIdDataLen (val), walkInstanceTree (val)
    local v1, v2

    if not getEngineFeatureEngineUGCValidatePropertiesSensible() then
        return
    end

    local v3 = {HiddenSurfaceRemovalAsset = {HSRData = getFIntUGCValidateMaxHSRDataLen()}}

    if getFFlagUGCValidateDisallowAeroMeshData() then
        v3.MeshPart = {AeroMeshData = 0}
    end

    if getFFlagUGCValidateWrapDataCaps() then
        local consumerEnv = a2.consumerConfig.consumerEnv
        v1 = consumerEnv == ValidationEnums.ConsumerEnv.Backend
        v2 = (if not getFFlagUGCValidateTemporaryIdsBackendOnly() then
            consumerEnv ~= ValidationEnums.ConsumerEnv.IEC
        else
            consumerEnv == ValidationEnums.ConsumerEnv.Backend)
            and table.find(u53, a2.uploadCategory) ~= nil
        local v4 = {HSRMeshIdData = getFIntUGCValidateMaxHSRMeshIdDataLen()}
        local v5 = {HSRMeshIdData = getFIntUGCValidateMaxHSRMeshIdDataLen()}

        if v1 then
            v4.HSRData = 0
            v5.HSRData = 0
        end

        if v2 then
            v4.TemporaryCageMeshId = 0
            v5.TemporaryCageMeshId = 0
            v5.TemporaryReferenceId = 0
        end

        v3.WrapTarget = v4
        v3.WrapLayer = v5
    end

    walkInstanceTree(a1, a2.rootInstance, v3)

    v1 = nil
    v2 = nil

    for i, j in a2.hsrAssets, v1, v2 do
        for k, n in j do
            walkInstanceTree(v6, n, v3)
        end
    end
end

return v2