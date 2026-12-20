-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation
-- Decompile time: 15.61 ms

local _script = script
local getEngineFeatureUGCValidationWithContextEntrypoint = require(_script.flags.getEngineFeatureUGCValidationWithContextEntrypoint)
local Analytics = require(_script.Analytics)
local Constants = require(_script.Constants)
local BundlesMetadata = require(_script.util.BundlesMetadata)
local canUploadBundlesAsync = require(_script.util.canUploadBundlesAsync)
local createUGCBodyPartFolders = require(_script.util.createUGCBodyPartFolders)
local isLayeredClothing = require(_script.util.isLayeredClothing)
local RigidOrLayeredAllowed = require(_script.util.RigidOrLayeredAllowed)

require(_script.util.Types)

local createEditableInstancesForContext = require(_script.util.createEditableInstancesForContext)
local destroyEditableInstances = require(_script.util.destroyEditableInstances)
local ValidationHints = require(_script.util.ValidationHints)
local validateInternal = require(_script.validation.validateInternal)
local validateLayeredClothingAccessoryMeshPartAssetFormat = require(_script.validation.validateLayeredClothingAccessoryMeshPartAssetFormat)
local validateLegacyAccessoryMeshPartAssetFormat = require(_script.validation.validateLegacyAccessoryMeshPartAssetFormat)
local validateFullBody = require(_script.validation.validateFullBody)
local validateShoes = require(_script.validation.validateShoes)
local validateBundleReadyForUpload = require(_script.validation.validateBundleReadyForUpload)
local validateShoesBundleReadyForUpload = require(_script.validation.validateShoesBundleReadyForUpload)
local validateAnimationBundleReadyForUpload = require(_script.validation.validateAnimationBundleReadyForUpload)
local validateDynamicHeadMeshPartFormat = require(_script.validation.validateDynamicHeadMeshPartFormat)
local ValidationManager = require(_script.validationSystem.ValidationManager)
local getFFlagDebugUGCDisableAssetQualityChecks = require(_script.flags.getFFlagDebugUGCDisableAssetQualityChecks)
local getFFlagUGCValidateBackendInExperienceViaCanPublish = require(_script.flags.getFFlagUGCValidateBackendInExperienceViaCanPublish)
local getFFlagUGCValidationAllowFullVaas = require(_script.flags.getFFlagUGCValidationAllowFullVaas)
local LegacyValidationAdapter = require(_script.util.LegacyValidationAdapter)
local AssetQualityValidationClient = require(_script.util.AssetQualityValidationClient)
local SplitHumanoidRigDescriptionForUpload = require(_script.util.SplitHumanoidRigDescriptionForUpload)
local UnpublishedDependencies = require(_script.util.UnpublishedDependencies)
local v1 = {
    ValidateAsset = ValidationManager.ValidateAsset,
    ValidateFinalizedBundle = ValidationManager.ValidateFinalizedBundle,
    combineResultsIntoLegacy = LegacyValidationAdapter.combineResultsIntoLegacy,
    mergeLegacyIntoModern = LegacyValidationAdapter.mergeLegacyIntoModern,
    isBackendInExperienceViaCanPublishEnabled = getFFlagUGCValidateBackendInExperienceViaCanPublish,
    shouldSkipAssetQualityChecks = getFFlagDebugUGCDisableAssetQualityChecks,
    isFullVaasEnabled = getFFlagUGCValidationAllowFullVaas,
    SplitHrdInUpload = SplitHumanoidRigDescriptionForUpload.fixUploadInstance,
    AssetQualityValidationClient = AssetQualityValidationClient,
}

if getEngineFeatureUGCValidationWithContextEntrypoint() then
    function v1.validateWithContext(a1)
        -- Line: 55
        -- upvalues: Analytics (val), createEditableInstancesForContext (val), UnpublishedDependencies (val)
        -- upvalues: validateInternal (val), destroyEditableInstances (val)
        assert(a1.instances ~= nil, "instances required in validationContext for validateWithContext")
        assert(a1.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateWithContext")

        local instances = a1.instances
        local isServer = a1.isServer
        local assetTypeEnum = a1.assetTypeEnum
        local allowEditableInstances = a1.allowEditableInstances
        local v1 = tick()

        Analytics.setMetadata({entrypoint = "validate", assetType = assetTypeEnum.Name, isServer = isServer})

        local v2, v3 = createEditableInstancesForContext.processAll(instances, allowEditableInstances)

        if not v2 then
            if not isServer then
                return v2, v3
            else
                if UnpublishedDependencies.shouldReturnOnLoadFailure(a1) then
                    return false, {}
                end

                error(v3[1])
            end
        end

        a1.editableMeshes = v3.editableMeshes
        a1.editableImages = v3.editableImages
        a1.lastTickSeconds = tick()

        if a1.requireAllFolders == nil then
            a1.requireAllFolders = true
        end

        local v4, v5 = validateInternal(a1)
        destroyEditableInstances(a1.editableMeshes, a1.editableImages)

        if v4 then
            Analytics.recordScriptTime(script.Name, v1, a1)
            Analytics.reportScriptTimes(a1)
        end

        Analytics.reportCounter(v4, if assetTypeEnum ~= Enum.AssetType.DynamicHead then "BodyPart" else "Head", a1)

        return v4, v5
    end
end

function v1.validate(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 118
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), validateInternal (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a1: table, a3: boolean?, a4: boolean?, a6: string?, a7: number?, a8: boolean?, a10: boolean?
    -- types: a11: boolean?, a12: boolean?
    local v1 = tick()
    Analytics.setMetadata({entrypoint = "validate", assetType = a2.Name, isServer = a3})

    local v2, v3 = createEditableInstancesForContext.processAll(a1, a8)

    if not v2 then
        if not a3 then
            return v2, v3
        else
            error(v3[1])
        end
    end

    local v4 = {
        isAsync = false,
        instances = a1,
        assetTypeEnum = a2,
        allowUnreviewedAssets = a4,
        restrictedUserIds = a5,
        isServer = a3,
        token = a6,
        universeId = a7,
        allowEditableInstances = a8,
        bypassFlags = a9,
        validateMeshPartAccessories = if a11 == nil then true else a11,
        lastTickSeconds = tick(),
        shouldYield = a10,
        editableMeshes = v3.editableMeshes,
        editableImages = v3.editableImages,
        requireAllFolders = if a12 == nil then true else a12,
    }
    local v5, v6 = validateInternal(v4)

    destroyEditableInstances(v4.editableMeshes, v4.editableImages)

    if v5 then
        Analytics.recordScriptTime(script.Name, v1, v4)
        Analytics.reportScriptTimes(v4)
    end

    Analytics.reportCounter(v5, if a2 ~= Enum.AssetType.DynamicHead then "BodyPart" else "Head", v4)

    return v5, v6
end

function v1.validateAsync(a1, a2, a3, a4, a5, a6)
    -- Line: 189
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), validateInternal (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a1: table, a3: function, a4: boolean?, a5: boolean?
    Analytics.setMetadata({entrypoint = "validateAsync", assetType = a2.Name, isServer = a4})

    local v1, v2 = createEditableInstancesForContext.processAll(a1)

    if not v1 then
        if not a4 then
            a3(v1, v2)
        else
            error(v2[1])
        end
    end

    local u23 = {
        token = "",
        isAsync = true,
        validateMeshPartAccessories = false,
        instances = a1,
        assetTypeEnum = a2,
        allowUnreviewedAssets = a5,
        restrictedUserIds = a6,
        isServer = a4,
        editableMeshes = v2.editableMeshes,
        editableImages = v2.editableImages,
    }
    coroutine.wrap(function()
        -- Line: 225
        -- upvalues: a3 (val), validateInternal (upval), u23 (val), destroyEditableInstances (upval)
        a3(validateInternal(u23))
        destroyEditableInstances(u23.editableMeshes, u23.editableImages)
    end)()
end

function v1.validateMeshPartFormat(a1, a2, a3, a4, a5)
    -- Line: 235
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), validateDynamicHeadMeshPartFormat (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a1: table, a3: boolean?, a4: boolean?
    Analytics.setMetadata({entrypoint = "validateMeshPartFormat", assetType = a2.Name, isServer = a3})
    assert(Enum.AssetType.DynamicHead == a2)

    local v1, v2 = createEditableInstancesForContext.processAll(a1)

    if not v1 then
        if not a3 then
            return v1, v2
        else
            error(v2[1])
        end
    end

    local v3 = {
        validateMeshPartAccessories = false,
        instances = a1,
        assetTypeEnum = a2,
        allowUnreviewedAssets = a4,
        restrictedUserIds = a5,
        isServer = a3,
        editableMeshes = v2.editableMeshes,
        editableImages = v2.editableImages,
    }
    local v4, v5 = validateDynamicHeadMeshPartFormat(v3)

    destroyEditableInstances(v3.editableMeshes, v3.editableImages)

    return v4, v5
end

function v1.validateAsyncMeshPartFormat(a1, a2, a3, a4, a5, a6)
    -- Line: 282
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), validateDynamicHeadMeshPartFormat (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a1: table, a3: function, a4: boolean?, a5: boolean?
    Analytics.setMetadata({entrypoint = "validateAsyncMeshPartFormat", assetType = a2.Name, isServer = a4})
    assert(Enum.AssetType.DynamicHead == a2)

    local v1, v2 = createEditableInstancesForContext.processAll(a1)

    if not v1 then
        if not a4 then
            a3(v1, v2)
        else
            error(v2[1])
        end
    end

    local u32 = {
        validateMeshPartAccessories = false,
        instances = a1,
        assetTypeEnum = a2,
        allowUnreviewedAssets = a5,
        restrictedUserIds = a6,
        isServer = a4,
        editableMeshes = v2.editableMeshes,
        editableImages = v2.editableImages,
    }
    coroutine.wrap(function()
        -- Line: 320
        -- upvalues: a3 (val), validateDynamicHeadMeshPartFormat (upval), u32 (val), destroyEditableInstances (upval)
        a3(validateDynamicHeadMeshPartFormat(u32))
        destroyEditableInstances(u32.editableMeshes, u32.editableImages)
    end)()
end

if getEngineFeatureUGCValidationWithContextEntrypoint() then
    function v1.validateMeshPartAssetFormatWithContext(a1)
        -- Line: 330
        -- upvalues: Analytics (val), createEditableInstancesForContext (val), isLayeredClothing (val)
        -- upvalues: validateLayeredClothingAccessoryMeshPartAssetFormat (val)
        -- upvalues: validateLegacyAccessoryMeshPartAssetFormat (val), destroyEditableInstances (val)
        local v1, v2
        assert(a1.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateMeshPartAssetFormatWithContext")
        assert(a1.instances ~= nil, "instances required in validationContext for validateMeshPartAssetFormatWithContext")

        local instances = a1.instances
        local assetTypeEnum = a1.assetTypeEnum
        local isServer = a1.isServer
        local specialMeshAccessory = a1.specialMeshAccessory

        Analytics.setMetadata({
            entrypoint = "validateMeshPartAssetFormat2",
            assetType = assetTypeEnum.Name,
            isServer = isServer,
        })

        local v3, v4 = createEditableInstancesForContext.processAll(instances)

        if not v3 then
            if not isServer then
                return v3, v4
            else
                error(v4[1])
            end
        end

        a1.editableMeshes = v4.editableMeshes
        a1.editableImages = v4.editableImages
        a1.validateMeshPartAccessories = false

        if not isLayeredClothing(instances[1]) then
            v2, v1 = validateLegacyAccessoryMeshPartAssetFormat(specialMeshAccessory, a1)
        else
            v2, v1 = validateLayeredClothingAccessoryMeshPartAssetFormat(specialMeshAccessory, a1)
        end

        destroyEditableInstances(a1.editableMeshes, a1.editableImages)

        return v2, v1
    end
end

function v1.validateMeshPartAssetFormat2(a1, a2, a3, a4, a5, a6)
    -- Line: 384
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), isLayeredClothing (val)
    -- upvalues: validateLayeredClothingAccessoryMeshPartAssetFormat (val)
    -- upvalues: validateLegacyAccessoryMeshPartAssetFormat (val), destroyEditableInstances (val)
    -- types: a1: table, a2: userdata, a4: boolean?, a5: boolean?
    local v1, v2
    Analytics.setMetadata({entrypoint = "validateMeshPartAssetFormat2", assetType = a3.Name, isServer = a4})

    local v3, v4 = createEditableInstancesForContext.processAll(a1)

    if not v3 then
        if not a4 then
            return v3, v4
        else
            error(v4[1])
        end
    end

    local v5 = {
        validateMeshPartAccessories = false,
        instances = a1,
        assetTypeEnum = a3,
        allowUnreviewedAssets = a5,
        isServer = a4,
        editableMeshes = v4.editableMeshes,
        editableImages = v4.editableImages,
    }

    if not isLayeredClothing(a1[1]) then
        v1, v2 = validateLegacyAccessoryMeshPartAssetFormat(a2, v5)
    else
        v1, v2 = validateLayeredClothingAccessoryMeshPartAssetFormat(a2, v5)
    end

    destroyEditableInstances(v5.editableMeshes, v5.editableImages)

    return v1, v2
end

v1.validateBundleReadyForUpload = validateBundleReadyForUpload
v1.validateShoesBundleReadyForUpload = validateShoesBundleReadyForUpload
v1.validateAnimationBundleReadyForUpload = validateAnimationBundleReadyForUpload
v1.util = {
    BundlesMetadata = BundlesMetadata,
    createUGCBodyPartFolders = createUGCBodyPartFolders,
    canUploadBundlesAsync = canUploadBundlesAsync,
}
v1.util.isLayeredClothingAllowed = RigidOrLayeredAllowed.isLayeredClothingAllowed
v1.util.isRigidAccessoryAllowed = RigidOrLayeredAllowed.isRigidAccessoryAllowed

if getEngineFeatureUGCValidationWithContextEntrypoint() then
    function v1.validateFullBodyWithContext(a1)
        -- Line: 489
        -- upvalues: Analytics (val), createEditableInstancesForContext (val), UnpublishedDependencies (val)
        -- upvalues: validateFullBody (val), destroyEditableInstances (val)
        local v1, v2
        assert(a1.fullBodyData ~= nil, "fullBodyData required in validationContext for validateFullBodyWithContext")

        local isServer = a1.isServer
        local fullBodyData = a1.fullBodyData
        local allowEditableInstances = a1.allowEditableInstances

        Analytics.setMetadata({entrypoint = "validateFullBody", assetType = "", isServer = isServer})

        local v3 = tick()
        local v4 = {}
        local v5 = nil
        local v6 = nil
        local v7 = a1

        for i, j in fullBodyData, v5, v6 do
            for k, n in j.allSelectedInstances do
                table.insert(v4, n)
            end
        end

        v1, v5 = createEditableInstancesForContext.processAll(v4, allowEditableInstances)

        if not v1 then
            if not isServer then
                return v1, v5
            else
                if UnpublishedDependencies.shouldReturnOnLoadFailure(v7) then
                    return false, {}
                end

                error(v5[1])
            end
        end

        v7.editableMeshes = v5.editableMeshes
        v7.editableImages = v5.editableImages
        v7.lastTickSeconds = tick()

        if v7.requireAllFolders == nil then
            v7.requireAllFolders = true
        end

        v6, v2 = validateFullBody(v7)
        destroyEditableInstances(v7.editableMeshes, v7.editableImages)

        if v6 then
            Analytics.recordScriptTime(script.Name, v3, v7)
            Analytics.reportScriptTimes(v7)
        end

        Analytics.reportCounter(v6, "FullBody", v7)

        return v6, v2
    end
end

function v1.validateFullBody(a1, a2, a3, a4, a5, a6)
    -- Line: 555
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), validateFullBody (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a2: boolean?, a3: boolean?, a5: boolean?, a6: boolean?
    local v1
    Analytics.setMetadata({entrypoint = "validateFullBody", assetType = "", isServer = a2})

    local v2 = tick()
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a3, a2

    for i, j in a1, v4, v5 do
        for k, n in j.allSelectedInstances do
            table.insert(v3, n)
        end
    end

    v1, v4 = createEditableInstancesForContext.processAll(v3, v6)

    if not v1 then
        if not v7 then
            return v1, v4
        else
            error(v4[1])
        end
    end

    v5 = {
        validateMeshPartAccessories = false,
        fullBodyData = v8,
        isServer = v7,
        allowEditableInstances = v6,
        bypassFlags = v9,
        lastTickSeconds = tick(),
        shouldYield = v10,
        editableMeshes = v4.editableMeshes,
        editableImages = v4.editableImages,
        requireAllFolders = if v11 == nil then true else v11,
    }
    local v12, v13 = validateFullBody(v5)

    destroyEditableInstances(v5.editableMeshes, v5.editableImages)

    if v12 then
        Analytics.recordScriptTime(script.Name, v2, v5)
        Analytics.reportScriptTimes(v5)
    end

    Analytics.reportCounter(v12, "FullBody", v5)

    return v12, v13
end

function v1.validateShoesWithContext(a1)
    -- Line: 617
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), UnpublishedDependencies (val)
    -- upvalues: validateShoes (val), destroyEditableInstances (val)
    local v1, v2
    assert(a1.fullBodyData ~= nil, "fullBodyData required in validationContext for validateShoes")

    local isServer = a1.isServer
    local fullBodyData = a1.fullBodyData
    local allowEditableInstances = a1.allowEditableInstances

    Analytics.setMetadata({entrypoint = "validateShoes", assetType = "", isServer = isServer})

    local v3 = tick()
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in fullBodyData, v5, v6 do
        for k, n in j.allSelectedInstances do
            table.insert(v4, n)
        end
    end

    v1, v5 = createEditableInstancesForContext.processAll(v4, allowEditableInstances)

    if not v1 then
        if not isServer then
            return v1, v5
        else
            if UnpublishedDependencies.shouldReturnOnLoadFailure(v7) then
                return false, {}
            end

            error(v5[1])
        end
    end

    v7.editableMeshes = v5.editableMeshes
    v7.editableImages = v5.editableImages
    v7.lastTickSeconds = tick()
    v6, v2 = validateShoes(v7)

    destroyEditableInstances(v7.editableMeshes, v7.editableImages)

    if v6 then
        Analytics.recordScriptTime(script.Name, v3, v7)
        Analytics.reportScriptTimes(v7)
    end

    Analytics.reportCounter(v6, "Shoes", v7)

    return v6, v2
end

function v1.preprocessDataAsync(a1, a2, a3, a4, a5)
    -- Line: 672
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), ValidationHints (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a2: boolean?, a3: boolean?, a5: boolean?
    Analytics.setMetadata({entrypoint = "preprocessDataAsync", assetType = "", isServer = a2})

    local v1 = tick()
    local v2 = {}

    for i, j in a1 do
        table.insert(v2, j)
    end

    local v3, v4 = createEditableInstancesForContext.processAll(v2, a3)

    if not v3 then
        if not a2 then
            return {ok = false, errors = v4}
        else
            error(v4[1])
        end
    end

    local v5 = {
        validateMeshPartAccessories = false,
        isServer = a2,
        allowEditableInstances = a3,
        bypassFlags = a4,
        lastTickSeconds = tick(),
        shouldYield = a5,
        editableMeshes = v4.editableMeshes,
        editableImages = v4.editableImages,
    }
    local v6 = ValidationHints.preprocessDataAsync(a1, v5)

    destroyEditableInstances(v5.editableMeshes, v5.editableImages)

    if v6.ok then
        Analytics.recordScriptTime("preprocessDataAsync", v1, v5)
        Analytics.reportScriptTimes(v5)
    end

    return v6
end

function v1.isPreprocessDataCached(a1, a2, a3)
    -- Line: 731
    -- upvalues: Analytics (val), ValidationHints (val)
    -- types: a3: boolean?
    Analytics.setMetadata({entrypoint = "isPreprocessDataCached", assetType = "", isServer = a3})

    local v1 = tick()
    local v2 = ValidationHints.isPreprocessDataCached(a1, a2)
    local v3 = {isServer = a3}

    Analytics.recordScriptTime("isPreprocessDataCached", v1, v3)
    Analytics.reportScriptTimes(v3)

    return v2
end

function v1.calculateScaleToValidateBoundsAsync(a1, a2, a3, a4, a5, a6)
    -- Line: 756
    -- upvalues: Analytics (val), createEditableInstancesForContext (val), ValidationHints (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a2: boolean?, a3: boolean?, a5: boolean?
    local v1
    Analytics.setMetadata({entrypoint = "calculateScaleToValidateBoundsAsync", assetType = "", isServer = a2})

    local v2 = tick()
    local v3 = nil

    if not a6 then
        v1 = {}

        for i, j in a1 do
            table.insert(v1, j)
        end

        local v4, v5 = createEditableInstancesForContext.processAll(v1, a3)
        v3 = v5

        if not v4 then
            if not a2 then
                return {ok = false, errors = v3}
            else
                error(v3[1])
            end
        end
    end

    v1 = {
        validateMeshPartAccessories = false,
        isServer = a2,
        allowEditableInstances = a3,
        bypassFlags = a4,
        lastTickSeconds = tick(),
        shouldYield = a5,
    }

    if not a6 then
        v1.editableMeshes = v3.editableMeshes
        v1.editableImages = v3.editableImages
    end

    local v6 = ValidationHints.calculateScaleToValidateBoundsAsync(a1, v1, a6)

    if not a6 then
        destroyEditableInstances(v1.editableMeshes, v1.editableImages)
    end

    if v6.ok then
        Analytics.recordScriptTime("calculateScaleToValidateBoundsAsync", v2, v1)
        Analytics.reportScriptTimes(v1)
    end

    return v6
end

v1.GUIDAttributeName = Constants.GUIDAttributeName

return v1