-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.UGCValidation.UGCValidationFunctionInstaller
-- Decompile time: 3.49 ms

local CorePackages = game:GetService("CorePackages")
local UGCValidationService = game:GetService("UGCValidationService")
local UGCValidation = require(CorePackages.Packages.UGCValidation)
local EngineFeature = game:GetEngineFeature("UGCValidationWithContextEntrypointFeature")
local u24 = game:DefineFastFlag("UGCValidateMigrateSchemaProperties2", false)
local u30 = game:DefineFastFlag("UGCValidateForwardIECRestrictedUserIds", false)

local function UGCValidationFunction(a1)
    -- Line: 10
    -- upvalues: EngineFeature (val), UGCValidation (val), u24 (val), u30 (val)
    local v1, v2
    local instances = a1.instances
    local assetType = a1.assetType
    local isServer = a1.isServer
    local fullBodyData = a1.fullBodyData
    local allowUnreviewedAssets = a1.allowUnreviewedAssets
    local restrictedUserIds = a1.restrictedUserIds
    local token = a1.token
    local universeId = a1.universeId
    local requireAllFolders = a1.requireAllFolders
    local v3 = {skipSnapshot = true, skipPhysicsDataReset = true, skipValidateHSR = true}

    if EngineFeature then
        local v4 = {
            allowEditableInstances = true,
            shouldYield = true,
            validateMeshPartAccessories = true,
            instances = instances,
            assetTypeEnum = assetType,
            isServer = isServer,
            allowUnreviewedAssets = allowUnreviewedAssets,
            restrictedUserIds = restrictedUserIds,
            token = token,
            universeId = universeId,
            requireAllFolders = requireAllFolders,
            bypassFlags = v3,
        }
        v1 = {
            allowEditableInstances = true,
            shouldYield = true,
            validateMeshPartAccessories = false,
            fullBodyData = fullBodyData,
            isServer = isServer,
            bypassFlags = v3,
            requireAllFolders = requireAllFolders,
        }

        if not fullBodyData then
            v1, v2 = UGCValidation.validateWithContext(v4)
        else
            v1, v2 = UGCValidation.validateFullBodyWithContext(v1)
        end
    elseif not fullBodyData then
        v1, v2 = UGCValidation.validate(instances, assetType, isServer, allowUnreviewedAssets, restrictedUserIds, token, universeId, true, v3, true, true, requireAllFolders)
    else
        v1, v2 = UGCValidation.validateFullBody(fullBodyData, isServer, true, v3, true, requireAllFolders)
    end

    local v5 = v1
    local v6 = v2
    v1 = {}
    v1.source = if not isServer then "InExpClient" else "InExpServer"
    v1.enforceR15FolderStructure = requireAllFolders or false
    v2 = UGCValidation.shouldSkipAssetQualityChecks and UGCValidation.shouldSkipAssetQualityChecks()
        or nil
    v1.skipAssetQualityChecks = v2

    if not u24 then
        v2 = nil
    else
        v2 = {token = token, universeId = universeId}
        v2.restrictedUserIds = if not u30 then nil else restrictedUserIds
    end

    v1.iecConfigs = v2
    local v7, v8 = UGCValidation.combineResultsIntoLegacy(v5, v6, if not fullBodyData then UGCValidation.ValidateAsset(instances, assetType, v1) else UGCValidation.ValidateFinalizedBundle(fullBodyData, Enum.BundleType.BodyParts, v1))

    if not v7 then
        return false, v8
    end

    return true, {"Success"}
end

return function() -- Line: 119; upvalues: UGCValidationService (val), UGCValidationFunction (val)
    UGCValidationService:RegisterUGCValidationFunction(UGCValidationFunction)
end