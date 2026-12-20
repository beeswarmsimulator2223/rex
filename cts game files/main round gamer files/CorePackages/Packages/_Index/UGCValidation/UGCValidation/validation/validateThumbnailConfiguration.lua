-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateThumbnailConfiguration
-- Decompile time: 2.36 ms

local UGCValidationService = game:GetService("UGCValidationService")
local u10 = game:DefineFastFlag("UGCValidationAddThumbnailFrustumCheckingv2", false)
local Parent = script.Parent.Parent

require(Parent.util.Types)

local Analytics = require(Parent.Analytics)

return function(a1, a2, a3, a4, a5)
    -- Line: 14
    -- upvalues: Analytics (val), u10 (val), UGCValidationService (val)
    -- types: a1: userdata, a2: userdata, a4: vector
    local ThumbnailConfiguration = a1:FindFirstChild("ThumbnailConfiguration")

    if ThumbnailConfiguration then
        local ThumbnailCameraTarget = ThumbnailConfiguration:FindFirstChild("ThumbnailCameraTarget")

        if ThumbnailCameraTarget.Value ~= a2 then
            Analytics.reportFailure(Analytics.ErrorType.validateThumbnailConfiguration_InvalidTarget, nil, a5)
            return false,
                {
                    string.format("Invalid target asset for thumbnail generation. Expected it to be '%s'.", a2:GetFullName()),
                }
        end

        if game:GetEngineFeature("EngineUGCValidateThumbnailerMeshInFrustum") and u10 then
            local CFrame = ThumbnailCameraTarget.Value.CFrame

            if UGCValidationService:CheckEditableMeshInCameraFrustum(a3.editableMesh, a4, CFrame, CFrame * ThumbnailConfiguration:FindFirstChild("ThumbnailCameraValue").Value)
                == false then
                Analytics.reportFailure(Analytics.ErrorType.validateThumbnailConfiguration_OutsideView, nil, a5)
                return false,
                    {
                        string.format("Asset '%s' is positioned outside the thumbnail camera view. You need to reposition the asset at the center of the camera view and try again.", a3.fullName),
                    }
            end
        end
    end

    return true
end