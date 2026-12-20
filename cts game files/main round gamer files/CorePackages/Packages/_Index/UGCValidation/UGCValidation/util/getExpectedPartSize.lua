-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getExpectedPartSize
-- Decompile time: 1.15 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getMeshSize = require(Parent.util.getMeshSize)
local pcallDeferred = require(Parent.util.pcallDeferred)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: getEditableMeshFromContext (val), pcallDeferred (val), getMeshSize (val)
    -- types: a1: userdata, a3: boolean?
    if a2.bypassFlags and a2.bypassFlags.skipPhysicsDataReset then
        if not a2.partSizes then
            a2.partSizes = {}
        end

        if a2.partSizes[a1] then
            return a2.partSizes[a1]
        end

        local u14 = {fieldName = "MeshId"}
        u14.fullName = a1:GetFullName()
        u14.contentId = a1.MeshId
        u14.context = a1.Name
        local v1, v2 = getEditableMeshFromContext(a1, "MeshId", a2)

        if not v1 then
            if a3 then
                return a1.MeshSize
            end

            return a1.Size
        end

        u14.editableMesh = v2

        if a2.editableMeshes[a1].MeshId.created then
            if a3 then
                return a1.MeshSize
            end

            return a1.Size
        end

        local v3, v4 = pcallDeferred(
            function() -- Line: 40; upvalues: getMeshSize (upval), u14 (val)
                return getMeshSize(u14)
            end,
            a2
        )

        if v3 then
            a2.partSizes[a1] = v4
            return v4
        end

        if a3 then
            return a1.MeshSize
        end

        return a1.Size
    end

    if a3 then
        return a1.MeshSize
    end

    return a1.Size
end