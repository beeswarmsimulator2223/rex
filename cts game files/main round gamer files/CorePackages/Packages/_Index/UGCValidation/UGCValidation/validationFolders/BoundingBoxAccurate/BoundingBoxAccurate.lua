-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.BoundingBoxAccurate.BoundingBoxAccurate
-- Decompile time: 3.86 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local bodyAssetMasksRenderer = require(Parent.util.bodyAssetMasksRenderer)
local AccurateBoundingBoxRasterUtil = require(Parent.util.AccurateBoundingBoxRasterUtil)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.renderMeshesData,
    },
    expectedFailures = {},
}

local function getAssetTypeFromUploadEnum(a1) -- Line: 33
    if a1.uploadEnum and a1.uploadEnum.assetType then
        return a1.uploadEnum.assetType
    end

    return nil
end

local function buildEditableMeshesFromSharedData(a1) -- Line: 40
    local rootInstance
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a1.renderMeshesData, v2, v3 do
        rootInstance = v4.rootInstance:FindFirstChild(i, true)

        if not rootInstance and v4.rootInstance.Name == i then
            rootInstance = v4.rootInstance
        end

        if rootInstance and j.editable then
            v1[rootInstance] = {MeshId = {created = false, instance = j.editable}}
        end
    end

    return v1
end

function v1.run(a1, a2)
    -- Line: 57
    -- upvalues: buildEditableMeshesFromSharedData (val), ValidationEnums (val), AccurateBoundingBoxRasterUtil (val)
    -- upvalues: bodyAssetMasksRenderer (val), ErrorSourceStrings (val)
    local assetType

    if not (if not a2.uploadEnum then
        nil
    else
        if not a2.uploadEnum.assetType then nil else a2.uploadEnum.assetType) then
        return
    end

    local rootInstance = a2.rootInstance
    local v1 = buildEditableMeshesFromSharedData(a2)
    local v2 = {
        shouldYield = false,
        assetTypeEnum = assetType,
        isServer = a2.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend,
        editableMeshes = v1,
    }
    local v3, v4 = bodyAssetMasksRenderer.new(rootInstance, AccurateBoundingBoxRasterUtil.getBoundsViewsForAssetType(assetType), v2)

    if not v3 then
        if v4 then
            for k, n in v4 do
                a1:fail(
                    ErrorSourceStrings.Keys.BoundingBox_ValidationFailed,
                    {reason = n}
                )
            end
        end

        return
    end

    local v5, v6 = AccurateBoundingBoxRasterUtil.validate(rootInstance, v4, v2)

    if not v5 and v6 then
        for i, j in v6 do
            a1:fail(
                ErrorSourceStrings.Keys.BoundingBox_ValidationFailed,
                {reason = j}
            )
        end
    end
end

return v1