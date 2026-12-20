-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getMeshInfo
-- Decompile time: 1.69 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)

local function getContent(a1, a2) -- Line: 12; upvalues: Constants (val); types: a1: userdata, a2: string
    if a2 == Constants.MESH_CONTENT_TYPE.RENDER_MESH then
        assert(a1:IsA("MeshPart"), "Only MESH_TYPE.RENDER_MESH is only supported for MeshPart")
        return a1.MeshId
    end

    if a2 == Constants.MESH_CONTENT_TYPE.OUTER_CAGE then
        assert(a1:IsA("BaseWrap"), "Only MESH_TYPE.OUTER_CAGE is only supported for BaseWrap")
        return a1.CageMeshId
    end

    if a2 == Constants.MESH_CONTENT_TYPE.INNER_CAGE then
        assert(a1:IsA("WrapLayer"), "Only MESH_TYPE.INNER_CAGE is only supported for WrapLayer")
        return a1.ReferenceMeshId
    end

    error("No valid mesh content type was provided")
end

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: getContent (val), Constants (val), getEditableMeshFromContext (val)
    -- types: a1: userdata, a2: string
    local v1 = getContent(a1, a2)
    local FullName = a1:GetFullName()
    local v2 = Constants.MESH_CONTENT_TYPE_TO_FIELD_NAME[a2]
    local v3, v4 = getEditableMeshFromContext(a1, v2, a3)

    if not v3 then
        return false,
            {
                string.format("Mesh for '%s' failed to load. Make sure the mesh exists and try again.", FullName),
            }
    end

    return true, nil,
        {
            fullName = FullName,
            fieldName = v2,
            contentId = v1,
            context = a1.ClassName,
            editableMesh = v4,
        }
end