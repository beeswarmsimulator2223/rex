-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLayeredClothingAccessoryMeshPartAssetFormatMatch
-- Decompile time: 1.55 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

return function(a1, a2, a3) -- Line: 7; upvalues: Analytics (val); types: a1: userdata, a2: userdata
    local Handle = a1:FindFirstChild("Handle")
    assert(Handle and Handle:IsA("MeshPart"))

    local Handle_2 = a2:FindFirstChild("Handle")
    assert(Handle_2 and Handle_2:IsA("MeshPart"))

    if Handle.MeshId ~= Handle_2.MeshId then
        Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessoryMeshPartAssetFormatMatch_MeshIdMismatch, nil, a3)
        return false,
            {
                string.format("Model meshId mismatch between MeshPart.MeshId and SpecialMesh.MeshId for %s. You need to match the meshIds and try again.", a1.Name),
            }
    end

    if Handle.TextureID == Handle_2.TextureID then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessoryMeshPartAssetFormatMatch_TextureIdMismatch, nil, a3)

    return false,
        {
            string.format("Model textureId mismatch between MeshPart.TextureID and SpecialMesh.TextureId for %s. You need to match the textureIds and try again.", a1.Name),
        }
end