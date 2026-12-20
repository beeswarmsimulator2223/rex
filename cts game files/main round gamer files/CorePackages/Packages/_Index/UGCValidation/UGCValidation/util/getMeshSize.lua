-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getMeshSize
-- Decompile time: 1.20 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent_2 = script.Parent.Parent

require(Parent_2.util.Types)

return function(a1) -- Line: 7; upvalues: UGCValidationService (val)
    local v1
    local EditableMeshVerts = UGCValidationService:GetEditableMeshVerts(a1.editableMesh)
    local v2 = (1 / 0)
    local v3 = (-1 / 0)
    local v4 = (1 / 0)
    local v5 = (-1 / 0)
    local v6 = (1 / 0)
    local v7 = (-1 / 0)
    local v8 = #EditableMeshVerts

    for i = 1, v8 do
        v1 = EditableMeshVerts[i]
        v2 = math.min(v2, v1.X)
        v4 = math.min(v4, v1.Y)
        v6 = math.min(v6, v1.Z)
        v3 = math.max(v3, v1.X)
        v5 = math.max(v5, v1.Y)
        v7 = math.max(v7, v1.Z)
    end

    return (Vector3.new(v3 - v2, v5 - v4, v7 - v6))
end