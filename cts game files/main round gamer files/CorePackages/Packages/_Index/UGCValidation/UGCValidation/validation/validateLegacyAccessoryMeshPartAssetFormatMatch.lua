-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLegacyAccessoryMeshPartAssetFormatMatch
-- Decompile time: 1.64 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

return function(a1, a2, a3) -- Line: 7; upvalues: Analytics (val); types: a1: userdata, a2: userdata
    local Handle = a1:FindFirstChild("Handle")
    assert(Handle and Handle:IsA("MeshPart"))

    local Handle_2 = a2:FindFirstChild("Handle")
    assert(Handle_2 and Handle_2:IsA("Part"))

    local SpecialMesh = Handle_2:FindFirstChildOfClass("SpecialMesh")
    assert(SpecialMesh)

    if Handle.MeshId ~= SpecialMesh.MeshId then
        Analytics.reportFailure(Analytics.ErrorType.validateLegacyAccessoryMeshPartAssetFormatMatch_MeshIdMismatch, nil, a3)
        return false,
            {
                string.format("Model meshId mismatch with rigid accessory SpecialMesh.MeshId for '%s'. You need to match the meshIds and try again.", a1.Name),
            }
    end

    local TextureID = Handle.TextureID

    if TextureID == "" then
        local SurfaceAppearance = Handle:FindFirstChildOfClass("SurfaceAppearance")

        if SurfaceAppearance then
            TextureID = SurfaceAppearance.ColorMap
        end
    end

    if TextureID == SpecialMesh.TextureId then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateLegacyAccessoryMeshPartAssetFormatMatch_TextureIdMismatch, nil, a3)

    return false,
        {
            string.format("Model textureId mismatch with rigid accessory SpecialMesh.TextureId for '%s'. You need to match the textureIds and try again.", a1.Name),
        }
end