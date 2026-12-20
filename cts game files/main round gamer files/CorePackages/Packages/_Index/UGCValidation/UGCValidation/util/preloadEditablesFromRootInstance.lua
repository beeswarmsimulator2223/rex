-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.preloadEditablesFromRootInstance
-- Decompile time: 1.47 ms

local UGCValidationService = game:GetService("UGCValidationService")
local u5 = {MeshId = true, CageMeshId = true, ReferenceMeshId = true}
local u6 = {
    TextureId = true,
    ColorMap = true,
    MetalnessMap = true,
    NormalMap = true,
    RoughnessMap = true,
    EmissiveMask = true,
}

return function(a1) -- Line: 17; upvalues: u5 (val), UGCValidationService (val), u6 (val); types: a1: userdata
    local v1
    local v2 = {}
    local v3 = {}
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    local v4 = nil
    local v5 = nil

    for i, j in Descendants, v4, v5 do
        if not j:IsA("BinaryStringValue") then
            if j:IsA("BinaryStringValue") and u6[j.Name] then
                v1 = j.Parent[j.Name]
                v3[v1] = (UGCValidationService:CreateEditableImageFromBinaryStringRobloxOnly(j))
            end
        elseif u5[j.Name] then
            v1 = j.Parent[j.Name]
            v2[v1] = (UGCValidationService:CreateEditableMeshFromBinaryStringRobloxOnly(j))
        elseif j:IsA("BinaryStringValue") and u6[j.Name] then
            v1 = j.Parent[j.Name]
            v3[v1] = (UGCValidationService:CreateEditableImageFromBinaryStringRobloxOnly(j))
        end
    end

    return v2, v3
end