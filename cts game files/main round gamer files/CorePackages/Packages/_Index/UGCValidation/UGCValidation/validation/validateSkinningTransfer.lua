-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateSkinningTransfer
-- Decompile time: 2.61 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local ConstantsInterface = require(Parent.ConstantsInterface)
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getFFlagUGCValidationEyebrowEyelashSupport = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)

return function(a1, a2)
    -- Line: 17
    -- upvalues: pcallDeferred (val), getEditableMeshFromContext (val), UGCValidationService (val), Analytics (val)
    -- upvalues: ConstantsInterface (val), getFFlagUGCValidationEyebrowEyelashSupport (val), Constants (val)
    -- types: a1: userdata
    local v1
    local assetTypeEnum = a2.assetTypeEnum
    local v2, v3 = pcallDeferred(
        function()
            -- Line: 23
            -- upvalues: getEditableMeshFromContext (upval), a1 (val), a2 (val), UGCValidationService (upval)
            local v1, v2 = getEditableMeshFromContext(a1, "MeshId", a2)

            if not v1 then
                error("Failed to retrieve MeshContent")
            end

            return UGCValidationService:GetEditableMeshSkinningTransferJointsInfo(v2)
        end,
        a2
    )

    if not v2 then
        Analytics.reportFailure(Analytics.ErrorType.validateSkinningTransfer_FailedToExecute, nil, a2)
        return false,
            {
                string.format("Failed to execute skinning transfer check for '%s'. Make sure the mesh exists and try again.", a1:GetFullName()),
            }
    end

    if next(v3) ~= nil then
        local v4 = {}

        for i in v3 do
            table.insert(v4, i)
        end

        local v5 = table.concat(v4, ", ")

        if ConstantsInterface.isBodyPart(assetTypeEnum) then
            Analytics.reportFailure(Analytics.ErrorType.validateSkinningTransfer_BodyPartsWithSpecialJoints, nil, a2)
            return false,
                {
                    string.format("Invalid joints [%s] found in body mesh '%s'. Please remove the joints and try again.", v5, a1:GetFullName()),
                }
        end

        local WrapLayer = a1:FindFirstChildOfClass("WrapLayer")
        assert(WrapLayer, "MeshPart isn't a body part, so it must be an accessory with a WrapLayer")

        if WrapLayer.AutoSkin ~= Enum.WrapLayerAutoSkin.EnabledOverride then
            Analytics.reportFailure(Analytics.ErrorType.validateSkinningTransfer_SkinningTransferOverride, nil, a2)
            return false,
                {
                    string.format("Skinning Transfer joints [%s] found in '%s'. WrapLayer.AutoSkin must be set to EnabledOverride when joints are present.", v5, a1:GetFullName()),
                }
        end
    end

    if getFFlagUGCValidationEyebrowEyelashSupport()
        and not v1
        and Constants.SkinningTransferRequiredTypes[assetTypeEnum] then
        Analytics.reportFailure(Analytics.ErrorType.validateSkinningTransfer_RequiredAssetTypes, nil, a2)
        return false,
            {
                (string.format("No Skinning Transfer joints found in '%s'. Accessories of type %s are required to use Skinning Transfer with RBX_Leader and RBX_Follower joints.", a1:GetFullName(), assetTypeEnum.Name)),
            }
    end

    for j, k in v3 do
        if not k then
            Analytics.reportFailure(Analytics.ErrorType.validateSkinningTransfer_Weights, nil, a2)
            return false,
                {
                    (string.format("Vert(s) in mesh '%s' are only partially weighted to joint %s. Vert(s) must be fully weighted to this joint.", a1:GetFullName(), j)),
                }
        end
    end

    return true
end