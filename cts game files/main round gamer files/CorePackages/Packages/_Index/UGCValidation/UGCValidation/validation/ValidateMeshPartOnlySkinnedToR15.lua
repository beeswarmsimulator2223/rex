-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.ValidateMeshPartOnlySkinnedToR15
-- Decompile time: 2.23 ms

local Parent = script.Parent.Parent
local UGCValidationService = game:GetService("UGCValidationService")
local Analytics = require(Parent.Analytics)
local util = Parent.util
local Constants = require(Parent.Constants)

require(util.Types)

local pcallDeferred = require(util.pcallDeferred)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning)
local getFFlagUGCValidationEnableR15plusSkinning = require(Parent.flags.getFFlagUGCValidationEnableR15plusSkinning)
local u33 = {}

function u33.validateMeshPart(a1, a2)
    -- Line: 22
    -- upvalues: getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning (val)
    -- upvalues: getFFlagUGCValidationEnableR15plusSkinning (val), getEditableMeshFromContext (val), Analytics (val)
    -- upvalues: pcallDeferred (val), UGCValidationService (val), Constants (val)
    -- types: a1: userdata
    if getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning()
        and getFFlagUGCValidationEnableR15plusSkinning() then
        error("ValidateMeshPartOnlySkinnedToR15 is deprecated. Use RigidSkinnedToSchema / LCSkinnedToSchema / BodySkinnedToSchema instead.")
    end

    local v1, u16 = getEditableMeshFromContext(a1, "MeshId", a2)

    if not v1 then
        Analytics.reportFailure(Analytics.ErrorType.validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning, nil, a2)
        return false,
            {
                (("Could not get editable mesh data for %*. Please retry later or make a bug report."):format(a1)),
            }
    end

    local v2, v3 = pcallDeferred(
        function() -- Line: 46; upvalues: UGCValidationService (upval), u16 (val)
            return {UGCValidationService:GetSkinnedJointNamesFromEditableMesh(u16)}
        end,
        a2
    )

    if not v2 then
        Analytics.reportFailure(Analytics.ErrorType.validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning, nil, a2)
        return false, {(("Could not get skinning data for %*. Please retry later or make a bug report."):format(a1))}
    end

    for i, j in v3 do
        if Constants.R15_STANDARD_JOINT_NAMES[j] == nil then
            Analytics.reportFailure(Analytics.ErrorType.validateBodyPartVertsSkinnedToR15_BodyIsSkinnedToFakeJoints, nil, a2)
            return false,
                {
                    (("%* is skinned to a non-standard joint %*. This part may only be skinned to standard R15 joints."):format(a1, j)),
                }
        end
    end

    return true
end

function u33.validateBodyParts(a1, a2)
    -- Line: 76
    -- upvalues: getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning (val)
    -- upvalues: getFFlagUGCValidationEnableR15plusSkinning (val), Constants (val), u33 (val)
    -- types: a1: userdata
    local v1, v2, v3

    if getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning()
        and getFFlagUGCValidationEnableR15plusSkinning() then
        error("ValidateMeshPartOnlySkinnedToR15 is deprecated. Use RigidSkinnedToSchema / LCSkinnedToSchema / BodySkinnedToSchema instead.")
    end

    for i, j in Constants.R15_BODY_PARTS do
        v1 = a1:FindFirstChild(j)

        if v1 then
            v2, v3 = u33.validateMeshPart(v1, a2)

            if not v2 then
                return v2, v3
            end
        end
    end

    return true
end

return u33