-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ThumbnailConfigValid.ThumbnailConfigValid
-- Decompile time: 3.64 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u26 = game:DefineFastFlag("UGCValidationAddThumbnailFrustumCheckingv2", false)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
    run = function(a1, a2) -- Line: 26; upvalues: ErrorSourceStrings (val), u26 (val), UGCValidationService (val)
        local rootInstance = a2.rootInstance
        local uploadEnum = a2.uploadEnum and a2.uploadEnum.assetType

        if uploadEnum ~= Enum.AssetType.EyebrowAccessory
            and uploadEnum ~= Enum.AssetType.EyelashAccessory then
            local ThumbnailConfiguration = rootInstance:FindFirstChild("ThumbnailConfiguration")

            if not ThumbnailConfiguration then
                return
            end

            local Handle = rootInstance:FindFirstChild("Handle")

            if Handle and Handle:IsA("BasePart") then
                local ThumbnailCameraTarget = ThumbnailConfiguration:FindFirstChild("ThumbnailCameraTarget")

                if not ThumbnailCameraTarget then
                    return
                end

                if ThumbnailCameraTarget.Value ~= Handle then
                    a1:fail(
                        ErrorSourceStrings.Keys.ThumbnailInvalidTarget,
                        {ExpectedTarget = Handle:GetFullName()}
                    )
                    return
                end

                if game:GetEngineFeature("EngineUGCValidateThumbnailerMeshInFrustum") and u26 then
                    local renderMeshesData = a2.renderMeshesData

                    if not renderMeshesData then
                        return
                    end

                    local v1 = renderMeshesData[Handle.Name]

                    if not v1 then
                        return
                    end

                    local CFrame = ThumbnailCameraTarget.Value.CFrame
                    local ThumbnailCameraValue = ThumbnailConfiguration:FindFirstChild("ThumbnailCameraValue")

                    if not ThumbnailCameraValue then
                        return
                    end

                    if UGCValidationService:CheckEditableMeshInCameraFrustum(v1.editable, v1.scale, CFrame, CFrame * ThumbnailCameraValue.Value)
                        == false then
                        a1:fail(
                            ErrorSourceStrings.Keys.ThumbnailOutsideView,
                            {InstancePath = Handle:GetFullName()}
                        )
                    end
                end
            end
        end
    end,
}