-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getMeshMinMax
-- Decompile time: 2.20 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)
local calculateMinMax = require(Parent.util.calculateMinMax)

local function getVerts(a1, a2, a3)
    -- Line: 14
    -- upvalues: pcallDeferred (val), UGCValidationService (val)
    -- types: a2: boolean?
    local v1, v2 = pcallDeferred(
        function() -- Line: 19; upvalues: UGCValidationService (upval), a1 (val)
            return UGCValidationService:GetEditableMeshVerts(a1.editableMesh)
        end,
        a3
    )

    if v1 then
        return true, nil, v2
    end

    local v3 = "Failed to read mesh: " .. a1.fullName

    if a2 then
        error(v3)
    end

    return false, {v3}
end

local function getBoundsInfo(a1, a2) -- Line: 36; upvalues: calculateMinMax (val); types: a2: vector?
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for k, v in pairs(a1) do
        v3 = if not v6 then v else v * v6
        v1, v2 = calculateMinMax(v4, v5, v3, v3)
        v4 = v1
        v5 = v2
    end

    return v4, v5
end

return function(a1, a2) -- Line: 47; upvalues: getVerts (val), getBoundsInfo (val)
    local v1, v2, v3 = getVerts(a1, a2.isServer, a2)

    if not v1 then
        return v1, v2
    end

    if v3 and #v3 ~= 0 then
        local v4, v5 = getBoundsInfo(v3, a1.scale)
        return true, nil, v4, v5
    end

    return false, {"Mesh: " .. a1.fullName .. " contains no verts"}
end