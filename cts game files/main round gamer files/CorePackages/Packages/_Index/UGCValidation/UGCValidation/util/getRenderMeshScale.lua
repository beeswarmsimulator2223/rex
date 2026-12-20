-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getRenderMeshScale
-- Decompile time: 0.88 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local getMeshInfo = require(Parent.util.getMeshInfo)
local getMeshMinMax = require(Parent.util.getMeshMinMax)
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)

return function(a1, a2)
    -- Line: 12
    -- upvalues: getMeshInfo (val), Constants (val), getMeshMinMax (val), getExpectedPartSize (val)
    -- types: a1: userdata
    local v1, v2, v3 = getMeshInfo(a1, Constants.MESH_CONTENT_TYPE.RENDER_MESH, a2)
    local v4 = v1

    if not v4 then
        return v4, v2
    end

    local v5, v6, v7, v8 = getMeshMinMax(v3, a2)
    v4 = v5

    if not v4 then
        return v4, v6
    end

    v5 = v8 - v7

    return true, nil, getExpectedPartSize(a1, a2) / v5
end