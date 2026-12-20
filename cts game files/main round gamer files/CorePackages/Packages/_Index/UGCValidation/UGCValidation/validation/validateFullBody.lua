-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateFullBody
-- Decompile time: 11.03 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.Types)

local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local validateWithSchema = require(Parent.util.validateWithSchema)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local createDynamicHeadMeshPartSchema = require(Parent.util.createDynamicHeadMeshPartSchema)
local createLimbsAndTorsoSchema = require(Parent.util.createLimbsAndTorsoSchema)
local resetPhysicsData = require(Parent.util.resetPhysicsData)
local ParseContentIds = require(Parent.util.ParseContentIds)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getFFlagDebugAllowHRDUploadOnBundleBackend = require(Parent.flags.getFFlagDebugAllowHRDUploadOnBundleBackend)

local function getInstance(a1, a2) -- Line: 24; types: a1: table, a2: string
    for i, j in a1 do
        if j.Name == a2 then
            return j
        end
    end

    return nil
end

local function validateAllAssetsWithSchema(a1, a2, a3)
    -- Line: 35
    -- upvalues: validateSingleInstance (val), validateWithSchema (val), createDynamicHeadMeshPartSchema (val)
    -- upvalues: createLimbsAndTorsoSchema (val)
    -- types: a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6, v7 = a3, a2

    for i, j in a1, v4, v5 do
        if Enum.AssetType.DynamicHead ~= j.assetTypeEnum then
            v3 = nil
            v1 = nil

            for k, n in v7, v3, v1 do
                for m, i5 in j.allSelectedInstances do
                    if i5.Name == n then
                        v2 = i5

                        if not v2
                            or not validateWithSchema(createLimbsAndTorsoSchema(j.assetTypeEnum, n, v6), v2, v6).success then
                            return false
                        end

                        break
                    end
                end

                v2 = nil

                if not v2
                    or not validateWithSchema(createLimbsAndTorsoSchema(j.assetTypeEnum, n, v6), v2, v6).success then
                    return false
                end
            end
        elseif not validateSingleInstance(j.allSelectedInstances, v6)
            or not validateWithSchema(createDynamicHeadMeshPartSchema(v6), j.allSelectedInstances[1], v6).success then
            return false
        end
    end

    return true
end

local function validateCorrectAssetTypesExist(a1) -- Line: 74; upvalues: ConstantsInterface (val)
    local v1 = {}
    local v2 = #ConstantsInterface.getBodyPartAssets()
    local v3 = 0

    for i, j in a1 do
        if not ConstantsInterface.isBodyPart(j.assetTypeEnum) or v1[j.assetTypeEnum] then
            return false
        end

        v1[j.assetTypeEnum] = true
        v3 = v3 + 1
    end

    return v3 == v2
end

local function createAllBodyPartsTable(a1, a2) -- Line: 92; types: a1: string
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        if Enum.AssetType.DynamicHead ~= j.assetTypeEnum then
            for k, n in j.allSelectedInstances do
                if n.Name == a1 then
                    for m, i5 in n:GetChildren() do
                        v1[i5.Name] = i5
                    end

                    break
                end
            end

            for i6, i7 in (nil):GetChildren() do
                v1[i7.Name] = i7
            end
        else
            v1[j.allSelectedInstances[1].Name] = j.allSelectedInstances[1]
        end
    end

    return v1
end

local function validateMeshIds(a1, a2) -- Line: 107; upvalues: ParseContentIds (val), Analytics (val)
    local v1 = {MeshPart = {"MeshId"}}
    local v2 = {MeshPart = {MeshId = true}}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        for k, n in j.allSelectedInstances do
            if not ParseContentIds.parseWithErrorCheck(
                {},
                {},
                n,
                v1,
                v2,
                v5
            ) then
                Analytics.reportFailure(Analytics.ErrorType.validateFullBody_MeshIdsMissing, nil, v5)
                return false,
                    {
                        "Unable to run full body validation due to previous errors detected while processing individual body parts",
                    }
            end
        end
    end

    return true
end

local function validateInstanceHierarchy(a1, a2, a3)
    -- Line: 144
    -- upvalues: validateCorrectAssetTypesExist (val), Analytics (val), validateAllAssetsWithSchema (val)
    -- upvalues: validateMeshIds (val)
    -- types: a2: table
    local isServer = if not a3 then nil else a3.isServer

    if not validateCorrectAssetTypesExist(a1) then
        Analytics.reportFailure(Analytics.ErrorType.validateFullBody_IncorrectAssetTypeSet, nil, a3)

        if isServer then
            error("Full body check did not receive the correct set of body part Asset Types (i.e. Head, Torso, LeftArm, RightArm, LeftLeg, RightLeg). Make sure the body model is valid and try again.")
        end

        return false,
            {
                "Full body check did not receive the correct set of body part Asset Types (i.e. Head, Torso, LeftArm, RightArm, LeftLeg, RightLeg). Make sure the body model is valid and try again.",
            }
    end

    if not validateAllAssetsWithSchema(a1, a2, a3) then
        Analytics.reportFailure(Analytics.ErrorType.validateFullBody_InstancesMissing, nil, a3)
        return false,
            {
                "Unable to run full body validation due to previous errors detected while processing individual body parts.",
            }
    end

    local v1, v2 = validateMeshIds(a1, a3)

    if not v1 then
        return false, v2
    end

    return true
end

local function resetAllPhysicsData(a1) -- Line: 178; upvalues: resetPhysicsData (val)
    local v1, v2

    for i, j in a1.fullBodyData do
        v1, v2 = resetPhysicsData(j.allSelectedInstances, a1)

        if not v1 then
            return false, {v2}
        end
    end

    return true
end

return function(a1)
    -- Line: 191
    -- upvalues: getFFlagDebugAllowHRDUploadOnBundleBackend (val), R15plusUtils (val), Constants (val)
    -- upvalues: validateInstanceHierarchy (val), resetAllPhysicsData (val), FailureReasonsAccumulator (val)
    -- upvalues: createAllBodyPartsTable (val)
    assert(a1.fullBodyData ~= nil, "fullBodyData required in validationContext for validateFullBody")

    local fullBodyData = a1.fullBodyData
    local requireAllFolders = a1.requireAllFolders

    if getFFlagDebugAllowHRDUploadOnBundleBackend() then
        R15plusUtils.setIsBackendBundleUpload(a1.isBackendBundleUpload == true)
    end

    local v1 = {Constants.FOLDER_NAMES.R15ArtistIntent}

    if requireAllFolders then
        table.insert(v1, Constants.FOLDER_NAMES.R15Fixed)
    end

    local v2, v3 = validateInstanceHierarchy(fullBodyData, v1, a1)

    if not v2 then
        if getFFlagDebugAllowHRDUploadOnBundleBackend() then
            R15plusUtils.setIsBackendBundleUpload(false)
        end

        return false, v3
    end

    local v4, v5 = resetAllPhysicsData(a1)

    if not v4 then
        if getFFlagDebugAllowHRDUploadOnBundleBackend() then
            R15plusUtils.setIsBackendBundleUpload(false)
        end

        return false, v5
    end

    v4 = FailureReasonsAccumulator.new()

    for i, j in v1 do
        assert((createAllBodyPartsTable(j, fullBodyData)))
    end

    if getFFlagDebugAllowHRDUploadOnBundleBackend() then
        R15plusUtils.setIsBackendBundleUpload(false)
    end

    return v4:getFinalResults()
end