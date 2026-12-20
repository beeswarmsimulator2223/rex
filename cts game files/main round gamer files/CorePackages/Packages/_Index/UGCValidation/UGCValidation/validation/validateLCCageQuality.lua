-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLCCageQuality
-- Decompile time: 2.35 ms

local Parent = script.Parent.Parent
local getCageMeshInfos = require(Parent.validation.getCageMeshInfos)
local getFStringLCCageQualityDocumentationLink = require(Parent.flags.getFStringLCCageQualityDocumentationLink)
local validateLCCagingRelevancy = require(Parent.validation.validateLCCagingRelevancy)
local validateRenderMeshInsideOuterCageMesh = require(Parent.validation.validateRenderMeshInsideOuterCageMesh)

require(Parent.util.Types)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: getCageMeshInfos (val), validateLCCagingRelevancy (val), validateRenderMeshInsideOuterCageMesh (val)
    -- upvalues: getFStringLCCageQualityDocumentationLink (val)
    -- types: a1: userdata
    local v1 = true
    local v2 = {}
    local WrapLayer = a1:FindFirstChild("Handle"):FindFirstChildOfClass("WrapLayer")

    assert(WrapLayer, "calling validateInstanceTree() means we would not get this far if there was no WrapLayer")

    local v3, v4, v5 = getCageMeshInfos(a1, a3)

    if v3 and v5 ~= nil then
        local v6 = {v5[1], v5[2]}
        local v7, v8 = unpack(v6)
        local v9, v10 = validateLCCagingRelevancy(v7, v8, a2, WrapLayer.ReferenceOrigin.Position, WrapLayer.CageOrigin.Position, a3)
        local v11 = v10

        if not v9 and v11 ~= nil then
            v1 = false

            for i, j in v11 do
                table.insert(v2, j)
            end
        end

        v9, v10 = validateRenderMeshInsideOuterCageMesh(WrapLayer, v8, a2, a3)

        if not v9 then
            table.insert(v2, (table.concat(v10, "\n")))

            v1 = false
        end

        if v1 then
            return true
        end

        if getFStringLCCageQualityDocumentationLink() ~= "" then
            table.insert(v2, (string.format("[Caging best practices](%s)", getFStringLCCageQualityDocumentationLink())))
        end

        return false, v2
    end

    return false, v4
end