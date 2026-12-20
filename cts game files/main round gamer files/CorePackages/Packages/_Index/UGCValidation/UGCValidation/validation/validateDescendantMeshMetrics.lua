-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateDescendantMeshMetrics
-- Decompile time: 7.61 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local validateSkinningTransfer = require(Parent.validation.validateSkinningTransfer)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local ParseContentIds = require(Parent.util.ParseContentIds)
local getMeshMinMax = require(Parent.util.getMeshMinMax)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning)

local function validateIsSkinned(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: Constants (val), Analytics (val), getEditableMeshFromContext (val), UGCValidationService (val)
    -- types: a1: userdata, a2: boolean?, a3: boolean?
    local err, success, v1
    local Attribute = a1:GetAttribute(Constants.AlternateMeshIdAttributeName)

    if a1.HasSkinnedMesh then
        success, err = pcall(function()
            -- Line: 40
            -- upvalues: getEditableMeshFromContext (upval), a1 (val), a4 (val), UGCValidationService (upval)
            local v1, v2 = getEditableMeshFromContext(a1, "MeshId", a4)

            if not v1 then
                error("Failed to retrieve MeshContent")
            end

            return UGCValidationService:ValidateSkinnedEditableMesh(v2)
        end)

        if not success then
            if a2 then
                error("Failed to retrieve mesh data to validate skinned mesh")
            end

            Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_FailedToLoadMesh, nil, a4)

            return false, {"Failed to retrieve mesh data to validate skinned mesh"}
        end

        if not err then
            v1 = ("Detected mismatch between model and skinned data for %*. You need to re-skin your model to fix this issue."):format(a1.Name)

            if a2 then
                error(v1)
            end

            Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_HasSkinnedMeshMismatch, nil, a4)

            return false, {v1}
        end

        return true
    end

    if Attribute ~= nil and Attribute ~= "" and a3 then
        success, err = pcall(function()
            -- Line: 40
            -- upvalues: getEditableMeshFromContext (upval), a1 (val), a4 (val), UGCValidationService (upval)
            local v1, v2 = getEditableMeshFromContext(a1, "MeshId", a4)

            if not v1 then
                error("Failed to retrieve MeshContent")
            end

            return UGCValidationService:ValidateSkinnedEditableMesh(v2)
        end)

        if not success then
            if a2 then
                error("Failed to retrieve mesh data to validate skinned mesh")
            end

            Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_FailedToLoadMesh, nil, a4)

            return false, {"Failed to retrieve mesh data to validate skinned mesh"}
        end

        if err then
            return true
        end

        v1 = ("Detected mismatch between model and skinned data for %*. You need to re-skin your model to fix this issue."):format(a1.Name)

        if a2 then
            error(v1)
        end

        Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_HasSkinnedMeshMismatch, nil, a4)

        return false, {v1}
    end

    Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_NoSkinningInfo, nil, a4)

    return false, {(("Missing skinning data for %*.MeshId. You need to skin your model."):format(a1.Name))}
end

local function validateMeshIsAtOrigin(a1, a2, a3, a4)
    -- Line: 84
    -- upvalues: Analytics (val)
    -- types: a2: vector?, a3: vector?
    if not (0.001 < (a2 + (a3 - a2) / 2).Magnitude) then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateDescendantMeshMetrics_TooFarFromOrigin, nil, a4)

    return false,
        {
            string.format("Bounds for the mesh '%s' are not centered at the origin. The max allowed distance is '%f'", a1.fullName, 0.001),
        }
end

return function(a1, a2)
    -- Line: 115
    -- upvalues: FailureReasonsAccumulator (val), ParseContentIds (val), Constants (val)
    -- upvalues: getEditableMeshFromContext (val), getMeshMinMax (val), validateMeshIsAtOrigin (val), Analytics (val)
    -- upvalues: validateIsSkinned (val), getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning (val)
    -- upvalues: validateSkinningTransfer (val)
    -- types: a1: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8
    local isServer = a2.isServer

    assert(a2.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateDescendantMeshMetrics")

    local allowEditableInstances = a2.allowEditableInstances
    local v9 = FailureReasonsAccumulator.new()
    local v10 = (ParseContentIds.parse(a1, Constants.MESH_CONTENT_ID_FIELDS, a2))
    local v11 = nil
    local v12 = nil
    local v13 = a2

    for i, j in v10, v11, v12 do
        v1 = {
            fullName = j.instance:GetFullName(),
            fieldName = j.fieldName,
            contentId = j.instance[j.fieldName],
            context = j.instance.Name,
        }
        v2, v3 = getEditableMeshFromContext(j.instance, j.fieldName, v13)

        if not v2 then
            return false,
                {
                    string.format("Failed to load mesh for '%s'. Make sure mesh exists and try again.", j.instance.Name),
                }
        end

        v1.editableMesh = v3

        if j.instance.ClassName == "MeshPart" then
            assert(j.fieldName == "MeshId")

            v4, v5, v6, v7 = getMeshMinMax(v1, v13)

            if not v4 then
                v9:updateReasons(false, v5)
            end

            if v4 then
                v8 = tick()
                v9:updateReasons((validateMeshIsAtOrigin(v1, v6, v7, v13)))
                Analytics.recordScriptTime("validateMeshIsAtOrigin", v8, v13)
            end

            v8 = tick()
            v9:updateReasons((validateIsSkinned(j.instance, isServer, allowEditableInstances, v13)))
            Analytics.recordScriptTime("validateIsSkinned", v8, v13)

            if not getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning() then
                v9:updateReasons((validateSkinningTransfer(j.instance, v13)))
            end
        elseif j.instance.ClassName == "WrapTarget" then
            assert(j.fieldName == "CageMeshId")

            v1.fullName = v1.fullName .. "OuterCage"
        end
    end

    return v9:getFinalResults()
end