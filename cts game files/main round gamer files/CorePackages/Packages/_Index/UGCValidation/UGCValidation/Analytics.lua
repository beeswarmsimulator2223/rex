-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.Analytics
-- Decompile time: 5.77 ms

local Parent = script.Parent
require(Parent.util.Types)

local RunService = game:GetService("RunService")
local UGCValidationService = game:GetService("UGCValidationService")
local StudioService = if not RunService:IsStudio() then nil else game:GetService("StudioService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local getEngineFeatureEngineUGCValidationReportScriptTime = require(Parent.flags.getEngineFeatureEngineUGCValidationReportScriptTime)
local getEngineFeatureEngineUGCValidationIECTelemetry = require(Parent.flags.getEngineFeatureEngineUGCValidationIECTelemetry)
local getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds = require(Parent.flags.getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local getFFlagUGCValidationEyebrowEyelashSupport = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)

local function joinTables(...) -- Line: 24
    local v1 = {}

    for i = 1, (select("#", ...)) do
        for j, k in select(i, ...) do
            v1[j] = k
        end
    end

    return v1
end

local u52 = {
    ErrorType = {
        resetPhysicsData_FailedToLoadMesh = "resetPhysicsData_FailedToLoadMesh",
        validateAccurateBoundingBox = "validateAccurateBoundingBox",
        validateScaleType_InvalidAvatarPartScaleType = "validateScaleType_InvalidAvatarPartScaleType",
        validateAssetCreator_DependencyNotOwnedByCreator = "validateAssetCreator_DependencyNotOwnedByCreator",
        validateAssetCreator_FailedToLoad = "validateAssetCreator_FailedToLoad",
        validateAssetCreator_TooManyDependencies = "validateAssetCreator_TooManyDependencies",
        validateAssetTransparency_AssetTransparencyThresholds = "validateAssetTransparency_AssetTransparencyThresholds",
        validateBodyPartCollisionFidelity = "validateBodyPartCollisionFidelity",
        validateCanLoad = "validateCanLoad",
        validateDependencies_IsNotApproved = "validateDependencies_IsNotApproved",
        validateDependencies_IsRestrictedUserId = "validateDependencies_IsRestrictedUserId",
        validateDependencies_IsReviewing = "validateDependencies_IsReviewing",
        validateDependencies_ParseFailure = "validateDependencies_ParseFailure",
        validateDescendantMeshMetrics_FailedToLoadMesh = "validateDescendantMeshMetrics_FailedToLoadMesh",
        validateDescendantMeshMetrics_HasSkinnedMeshMismatch = "validateDescendantMeshMetrics_HasSkinnedMeshMismatch",
        validateDescendantMeshMetrics_NoSkinningInfo = "validateDescendantMeshMetrics_NoSkinningInfo",
        validateDescendantMeshMetrics_TooFarFromOrigin = "validateDescendantMeshMetrics_TooFarFromOrigin",
        validateDynamicHeadMeshPartFormat_FailedToLoadMesh = "validateDynamicHeadMeshPartFormat_FailedToLoadMesh",
        validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMesh = "validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMesh",
        validateFullBody_IncorrectAssetTypeSet = "validateFullBody_IncorrectAssetTypeSet",
        validateFullBody_InstancesMissing = "validateFullBody_InstancesMissing",
        validateFullBody_MeshIdsMissing = "validateFullBody_MeshIdsMissing",
        validateHSR_NoWrapLayer = "validateHSR_NoWrapLayer",
        validateInstanceTree = "validateInstanceTree",
        validateInstanceTree_InvalidDescendants = "validateInstanceTree_InvalidDescendants",
        validateLayeredClothingAccessory_AssetTypeNotAllowedAsLayeredClothing = "validateLayeredClothingAccessory_AssetTypeNotAllowedAsLayeredClothing",
        validateLayeredClothingAccessory_FailedToLoadMesh = "validateLayeredClothingAccessory_FailedToLoadMesh",
        validateLayeredClothingAccessory_NoInnerCageId = "validateLayeredClothingAccessory_NoInnerCageId",
        validateLayeredClothingAccessory_NoMeshId = "validateLayeredClothingAccessory_NoMeshId",
        validateLayeredClothingAccessory_NoOuterCageId = "validateLayeredClothingAccessory_NoOuterCageId",
        validateLayeredClothingAccessory_NoWrapLayer = "validateLayeredClothingAccessory_NoWrapLayer",
        validateLayeredClothingAccessoryMeshPartAssetFormatMatch_MeshIdMismatch = "validateLayeredClothingAccessoryMeshPartAssetFormatMatch_MeshIdMismatch",
        validateLayeredClothingAccessoryMeshPartAssetFormatMatch_TextureIdMismatch = "validateLayeredClothingAccessoryMeshPartAssetFormatMatch_TextureIdMismatch",
        validateLegacyAccessory_AssetTypeNotAllowedAsRigidAccessory = "validateLegacyAccessory_AssetTypeNotAllowedAsRigidAccessory",
        validateLegacyAccessoryMeshPartAssetFormatMatch_MeshIdMismatch = "validateLegacyAccessoryMeshPartAssetFormatMatch_MeshIdMismatch",
        validateLegacyAccessoryMeshPartAssetFormatMatch_TextureIdMismatch = "validateLegacyAccessoryMeshPartAssetFormatMatch_TextureIdMismatch",
        validateLimbsAndTorso_FolderInfoMismatch = "validateLimbsAndTorso_FolderInfoMismatch",
        validateLimbsAndTorso_R6FolderHasChildren = "validateLimbsAndTorso_R6FolderHasChildren",
        validateLimbsAndTorso_TopLevelFolders = "validateLimbsAndTorso_TopLevelFolders",
        validateMeshPartAccessory_DoubleSided = "validateMeshPartAccessory_DoubleSided",
        validateMeshPartAccessory_FailedToLoadMesh = "validateMeshPartAccessory_FailedToLoadMesh",
        validateMeshPartAccessory_NoMeshId = "validateMeshPartAccessory_NoMeshId",
        validateMeshPartBodyPart_ValidateWithSchema = "validateMeshPartBodyPart_ValidateWithSchema",
        validatePackage_FailedToParse = "validatePackage_FailedToParse",
        validateSingleInstance_MultipleInstances = "validateSingleInstance_MultipleInstances",
        validateSingleInstance_ZeroInstances = "validateSingleInstance_ZeroInstances",
        validateSurfaceAppearances_InvalidAlphaMode = "validateSurfaceAppearances_InvalidAlphaMode",
        validateTags = "validateTags",
        validateThumbnailConfiguration_InvalidTarget = "validateThumbnailConfiguration_InvalidTarget",
        validateThumbnailConfiguration_OutsideView = "validateThumbnailConfiguration_OutsideView",
        validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMeshControls = "validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMeshControls",
        validateRenderMeshInsideOuterCageMesh_FailedToExecute = "validateRenderMeshInsideOuterCageMesh_FailedToExecute",
        validateRenderMeshInsideOuterCageMesh_MaxOutsideCageMeshExceeded = "validateRenderMeshInsideOuterCageMesh_MaxOutsideCageMeshExceeded",
        validateLayeredClothingAccessory_CageOriginOutOfBounds = "validateLayeredClothingAccessory_CageOriginOutOfBounds",
        validateBodyPart_CageOriginOutOfBounds = "validateBodyPart_CageOriginOutOfBounds",
        validateExcludedModifiedCageUVs_FailedToExecute = "validateExcludedModifiedCageUVs_FailedToExecute",
        validateExcludedModifiedCageUVs_UnexpectedUVValue = "validateExcludedModifiedCageUVs_UnexpectedUVValue",
        validateMainModifiedCageUVs_FailedToExecute = "validateMainModifiedCageUVs_FailedToExecute",
        validateMainModifiedCageUVs_TooFewModifiedUVsFound = "validateMainModifiedCageUVs_TooFewModifiedUVsFound",
        validateRenderMeshInsideModifiedOuterCageArea_FailedToExecute = "validateRenderMeshInsideModifiedOuterCageArea_FailedToExecute",
        validateRenderMeshInsideModifiedOuterCageArea_RenderMeshNotPositionedCorrectly = "validateRenderMeshInsideModifiedOuterCageArea_RenderMeshNotPositionedCorrectly",
        validateCagingRelevancy_FailedToExecute = "validateCagingRelevancy_FailedToExecute",
        validateCagingRelevancy_IrrelevantCaging = "validateCagingRelevancy_IrrelevantCaging",
        validateCageMeshDistance_FailedToExecute = "validateCageMeshDistance_FailedToExecute",
        validateCageMeshDistance_OuterCageToMeshDistance = "validateCageMeshDistance_OuterCageToMeshDistance",
        validatePartSizeWithinRenderSizeLimits_SizeExceeded = "validatePartSizeWithinRenderSizeLimits_SizeExceeded",
        validateLayeredClothingAccessory_HandleIsScaled = "validateLayeredClothingAccessory_HandleIsScaled",
        resetPhysicsData_LargeMass = "resetPhysicsData_LargeMass",
        validateBodyAttPosRelativeToParent_PartAboveParent = "validateBodyAttPosRelativeToParent_PartAboveParent",
        validateBodyAttPosRelativeToParent_ParentBelowPart = "validateBodyAttPosRelativeToParent_ParentBelowPart",
        validateBodyBlockingTests_ZeroMeshSize = "validateBodyBlockingTests_ZeroMeshSize",
        validateFullBody_ZeroMeshSize = "validateFullBody_ZeroMeshSize",
        validateDeformedLayeredClothingInRenderBounds_FailedToExecute = "validateDeformedLayeredClothingInRenderBounds_FailedToExecute",
        validateDeformedLayeredClothingInRenderBounds_ClothingOutOfBounds = "validateDeformedLayeredClothingInRenderBounds_ClothingOutOfBounds",
    },
}
u52.ErrorType.validateMeshSizeProperty_FailedToLoadMesh = "validateMeshSizeProperty_FailedToLoadMesh"
u52.ErrorType.validateMeshSizeProperty_Mismatch = "validateMeshSizeProperty_Mismatch"
u52.ErrorType.validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning = "validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning"
u52.ErrorType.validateBodyPartVertsSkinnedToR15_BodyIsSkinnedToFakeJoints = "validateBodyPartVertsSkinnedToR15_BodyIsSkinnedToFakeJoints"
u52.ErrorType.validateSkinningTransfer_FailedToExecute = "validateSkinningTransfer_FailedToExecute"
u52.ErrorType.validateSkinningTransfer_BodyPartsWithSpecialJoints = "validateSkinningTransfer_BodyPartsWithSpecialJoints"
u52.ErrorType.validateSkinningTransfer_SkinningTransferOverride = "validateSkinningTransfer_SkinningTransferOverride"
u52.ErrorType.validateSkinningTransfer_Weights = "validateSkinningTransfer_Weights"

if getFFlagUGCValidationEyebrowEyelashSupport() then
    u52.ErrorType.validateSkinningTransfer_RequiredAssetTypes = "validateSkinningTransfer_RequiredAssetTypes"
end

if getEngineFeatureEngineUGCValidatePropertiesSensible() then
    u52.ErrorType.validatePropertiesSensible_IncorrectPropertiesFound = "validatePropertiesSensible_IncorrectPropertiesFound"
end

u52.ErrorType.validateHSR_FileDataInvalid = "validateHSR_FileDataInvalid"
u52.ErrorType.validataHSR_HSRMeshIdsMismatch = "validataHSR_HSRMeshIdsMismatch"

if getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds() then
    u52.ErrorType.validateFACSJointTransformsWithinBounds_Error = "validateFACSJointTransformsWithinBounds_Error"
    u52.ErrorType.validateFACSJointTransformsWithinBounds_OOB = "validateFACSJointTransformsWithinBounds_OOB"
end

local ErrorType = u52.ErrorType
local v1 = {
    __index = function(a1, a2) -- Line: 147
        return (("UNREGISTERED_%*"):format(a2))
    end,
}

setmetatable(ErrorType, v1)

u52.metadata = {}

function u52.setMetadata(a1) -- Line: 154; upvalues: u52 (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[i] = (tostring(j))
    end

    u52.metadata = v1
end

function u52.shouldReportIECTelemetry(a1)
    -- Line: 162
    -- upvalues: getEngineFeatureEngineUGCValidationIECTelemetry (val), RunService (val)
    if not getEngineFeatureEngineUGCValidationIECTelemetry() or not a1 then
        return false
    end

    if not RunService:IsStudio() and a1.allowEditableInstances and a1.isServer then
        return true
    end

    return false
end

function u52.reportCounter(a1, a2, a3) -- Line: 178; upvalues: u52 (val), UGCValidationService (val)
    if u52.shouldReportIECTelemetry(a3) then
        UGCValidationService:ReportUGCValidationCounter(a1, a2)
    end
end

function u52.reportFailure(a1, a2, a3)
    -- Line: 184
    -- upvalues: RunService (val), joinTables (val), u52 (val), RbxAnalyticsService (val), StudioService (val)
    -- upvalues: UGCValidationService (val)
    -- types: a1: string, a2: table?
    local v1 = joinTables(
        u52.metadata,
        a2 or {},
        {
            errorType = a1,
            studioSid = RbxAnalyticsService:GetSessionId(),
            clientId = RbxAnalyticsService:GetClientId(),
            placeId = game.PlaceId,
            userId = if not StudioService then 0 else StudioService:GetUserId(),
        }
    )
    RbxAnalyticsService:SendEventDeferred(if not RunService:IsStudio() then "rcc" else "studio", "ugcValidation", "failure", v1)

    if u52.shouldReportIECTelemetry(a3) then
        UGCValidationService:ReportUGCValidationFailureTelemetry(a1)
    end
end

function u52.reportThumbnailing(a1, a2)
    -- Line: 204
    -- upvalues: RunService (val), joinTables (val), u52 (val), RbxAnalyticsService (val), StudioService (val)
    -- types: a1: number, a2: table?
    local v1 = joinTables(
        u52.metadata,
        a2 or {},
        {
            time = a1,
            studioSid = RbxAnalyticsService:GetSessionId(),
            clientId = RbxAnalyticsService:GetClientId(),
            placeId = game.PlaceId,
            userId = if not StudioService then 0 else StudioService:GetUserId(),
        }
    )
    RbxAnalyticsService:SendEventDeferred(if not RunService:IsStudio() then "rcc" else "studio", "ugcValidation", "thumbnailing", v1)
end

function u52.recordScriptTime(a1, a2, a3)
    -- Line: 216
    -- upvalues: getEngineFeatureEngineUGCValidationReportScriptTime (val)
    -- types: a1: string, a2: number
    if not getEngineFeatureEngineUGCValidationReportScriptTime() then
        return
    end

    if not a3.scriptTimes then
        a3.scriptTimes = {}
    end

    local scriptTimes = a3.scriptTimes

    if not scriptTimes[a1] then
        scriptTimes[a1] = 0
    end

    local v1 = tick() - a2
    scriptTimes[a1] = scriptTimes[a1] + v1
end

function u52.reportScriptTimes(a1)
    -- Line: 234
    -- upvalues: getEngineFeatureEngineUGCValidationReportScriptTime (val), RunService (val), u52 (val)
    -- upvalues: UGCValidationService (val)
    if not getEngineFeatureEngineUGCValidationReportScriptTime() then
        return
    end

    if a1.isServer and not RunService:IsStudio() and a1.scriptTimes then
        assert(u52.metadata, "Metadata is never nil")

        local entrypoint = u52.metadata.entrypoint
        local Name = "FullBody"

        if a1.assetTypeEnum then
            Name = a1.assetTypeEnum.Name
        elseif entrypoint and type(entrypoint) == "string" and #entrypoint > 0 then
            Name = entrypoint
        end

        UGCValidationService:ReportUGCValidationTelemetry(Name, a1.scriptTimes)
    end
end

return u52