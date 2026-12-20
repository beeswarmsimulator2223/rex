-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createTestValidationContext
-- Decompile time: 2.10 ms

local Parent_2 = script.Parent.Parent
local UGCValidationService = game:GetService("UGCValidationService")

require(Parent_2.util.Types)

return function(a1, a2) -- Line: 7; upvalues: UGCValidationService (val); types: a2: table
    local v1
    local v2 = {isServer = true, validateMeshPartAccessories = false, assetTypeEnum = a1}
    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a2, v5, v6 do
        for k, n in j:GetDescendants() do
            if n:IsA("BinaryStringValue") then
                if n.Name == "MeshId" or n.Name == "CageMeshId" then
                    if not v3[n.Parent] then
                        v3[n.Parent] = {}
                    end

                    v1 = v3[n.Parent]
                    v1[n.Name] = {
                        created = true,
                        instance = UGCValidationService:CreateEditableMeshFromBinaryStringRobloxOnly(n),
                    }
                elseif n.Name ~= "ReferenceMeshId" then
                    if not v4[n.Parent] then
                        v4[n.Parent] = {}
                    end

                    v1 = v4[n.Parent]
                    v1[n.Name] = {
                        created = true,
                        instance = UGCValidationService:CreateEditableImageFromBinaryStringRobloxOnly(n),
                    }
                else
                    if not v3[n.Parent] then
                        v3[n.Parent] = {}
                    end

                    v1 = v3[n.Parent]
                    v1[n.Name] = {
                        created = true,
                        instance = UGCValidationService:CreateEditableMeshFromBinaryStringRobloxOnly(n),
                    }
                end
            end
        end
    end

    v2.editableMeshes = v3
    v2.editableImages = v4

    return v2
end